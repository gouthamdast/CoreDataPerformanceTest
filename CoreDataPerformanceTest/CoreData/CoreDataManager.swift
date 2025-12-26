import Foundation
import CoreData

class CoreDataManager: DataManagerProtocol {
    private let persistenceController: PersistenceController
    private let metricsCollector: MetricsCollector
    
    init(persistenceController: PersistenceController = .shared, metricsCollector: MetricsCollector) {
        self.persistenceController = persistenceController
        self.metricsCollector = metricsCollector
    }
    
    // MARK: - Insert Test Data
    
    func insertTestData(userCount: Int, postsPerUser: Int, commentsPerPost: Int) async throws -> Int {
        let context = persistenceController.newBackgroundContext()
        var totalObjects = 0
        
        try await context.perform {
            try autoreleasepool {
                for userIndex in 0..<userCount {
                    let user = CDUser(context: context)
                    user.id = UUID()
                    user.name = "User \(userIndex)"
                    user.email = "user\(userIndex)@example.com"
                    user.createdAt = Date()
                    
                    for postIndex in 0..<postsPerUser {
                        let post = CDPost(context: context)
                        post.id = UUID()
                        post.title = "Post \(postIndex) by User \(userIndex)"
                        post.content = "This is the content of post \(postIndex)"
                        post.createdAt = Date().addingTimeInterval(-Double.random(in: 0...604800)) // Random date within last week
                        post.user = user  // Setting one side automatically updates the inverse
                        
                        for commentIndex in 0..<commentsPerPost {
                            let comment = CDComment(context: context)
                            comment.id = UUID()
                            comment.text = "Comment \(commentIndex) on post \(postIndex)"
                            comment.createdAt = Date()
                            comment.post = post
                            post.addToComments(comment)
                        }
                    }
                    
                    // Save periodically to avoid memory buildup
                    if userIndex % 10 == 0 && userIndex > 0 {
                        try context.save()
                        context.reset()
                    }
                }
                
                // Final save
                if context.hasChanges {
                    try context.save()
                }
            }
            
            totalObjects = userCount + (userCount * postsPerUser) + (userCount * postsPerUser * commentsPerPost)
        }
        
        return totalObjects
    }
    
    // MARK: - Fetch Without Prefetch
    
    func fetchAllUsersWithoutPrefetch() async throws -> Int {
        let context = persistenceController.container.viewContext
        var postCount = 0
        
        try await context.perform {
            let fetchRequest = CDUser.fetchRequest()
            self.metricsCollector.recordQuery()
            
            let users = try context.fetch(fetchRequest)
            
            for user in users {
                // Accessing posts triggers faulting (individual queries)
                if let posts = user.posts as? Set<CDPost> {
                    postCount += posts.count
                    // Each user's posts fetch is a separate query
                    self.metricsCollector.recordQuery()
                }
            }
        }
        
        return postCount
    }
    
    // MARK: - Fetch With Prefetch
    
    func fetchAllUsersWithPrefetch() async throws -> Int {
        let context = persistenceController.container.viewContext
        var postCount = 0
        
        try await context.perform {
            let fetchRequest = CDUser.fetchRequest()
            fetchRequest.relationshipKeyPathsForPrefetching = ["posts"]
            self.metricsCollector.recordQuery()
            
            let users = try context.fetch(fetchRequest)
            
            for user in users {
                // Posts are already loaded, no additional queries
                if let posts = user.posts as? Set<CDPost> {
                    postCount += posts.count
                }
            }
        }
        
        return postCount
    }
    
    // MARK: - Deep Traversal
    
    func performDeepTraversal() async throws -> Int {
        let context = persistenceController.container.viewContext
        var commentCount = 0
        
        try await context.perform {
            let fetchRequest = CDUser.fetchRequest()
            fetchRequest.relationshipKeyPathsForPrefetching = ["posts", "posts.comments"]
            self.metricsCollector.recordQuery()
            
            let users = try context.fetch(fetchRequest)
            
            for user in users {
                if let posts = user.posts as? Set<CDPost> {
                    for post in posts {
                        if let comments = post.comments as? Set<CDComment> {
                            commentCount += comments.count
                        }
                    }
                }
            }
        }
        
        return commentCount
    }
    
    // MARK: - Filtered Fetch
    
    func fetchFilteredUsers(daysAgo: Int) async throws -> Int {
        let context = persistenceController.container.viewContext
        var userCount = 0
        
        try await context.perform {
            let cutoffDate = Calendar.current.date(byAdding: .day, value: -daysAgo, to: Date())!
            
            let fetchRequest = CDUser.fetchRequest()
            fetchRequest.predicate = NSPredicate(format: "ANY posts.createdAt >= %@", cutoffDate as NSDate)
            fetchRequest.relationshipKeyPathsForPrefetching = ["posts"]
            self.metricsCollector.recordQuery()
            
            let users = try context.fetch(fetchRequest)
            userCount = users.count
        }
        
        return userCount
    }
    
    // MARK: - Batch Delete
    
    func batchDeleteUsers(count: Int) async throws -> Int {
        let context = persistenceController.newBackgroundContext()
        var deletedCount = 0
        
        try await context.perform {
            // Fetch users to delete
            let fetchRequest = CDUser.fetchRequest()
            fetchRequest.fetchLimit = count
            self.metricsCollector.recordQuery()
            
            let users = try context.fetch(fetchRequest)
            deletedCount = users.count
            
            // Delete users (cascade will handle posts and comments)
            for user in users {
                context.delete(user)
            }
            
            try context.save()
        }
        
        return deletedCount
    }
    
    // MARK: - Reset All Data
    
    func resetAllData() async throws {
        let context = persistenceController.newBackgroundContext()
        
        try await context.perform {
            // Delete all users (cascade will delete posts and comments)
            let userDeleteRequest = NSBatchDeleteRequest(fetchRequest: CDUser.fetchRequest())
            try context.execute(userDeleteRequest)
            
            try context.save()
        }
    }
    
    // MARK: - Get Object Counts
    
    func getObjectCounts() async throws -> (users: Int, posts: Int, comments: Int) {
        let context = persistenceController.container.viewContext
        
        return try await context.perform {
            let userCount = try self.countObjects(for: CDUser.self, in: context)
            let postCount = try self.countObjects(for: CDPost.self, in: context)
            let commentCount = try self.countObjects(for: CDComment.self, in: context)
            
            self.metricsCollector.recordQueries(3)
            
            return (users: userCount, posts: postCount, comments: commentCount)
        }
    }
    
    // MARK: - Helper Methods
    
    private func countObjects<T: NSManagedObject>(for type: T.Type, in context: NSManagedObjectContext) throws -> Int {
        let fetchRequest = NSFetchRequest<T>(entityName: String(describing: type))
        fetchRequest.resultType = .countResultType
        
        let countResult = try context.fetch(fetchRequest as! NSFetchRequest<NSFetchRequestResult>)
        return (countResult.first as? Int) ?? 0
    }
}
