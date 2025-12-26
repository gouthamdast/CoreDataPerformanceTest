import Foundation
import CoreData

class ManualDataManager: DataManagerProtocol {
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
                    let user = ManualUser(context: context)
                    user.id = UUID()
                    user.name = "User \(userIndex)"
                    user.email = "user\(userIndex)@example.com"
                    user.createdAt = Date()

                    for postIndex in 0..<postsPerUser {
                        let post = ManualPost(context: context)
                        post.id = UUID()
                        post.title = "Post \(postIndex) by User \(userIndex)"
                        post.content = "This is the content of post \(postIndex)"
                        post.createdAt = Date().addingTimeInterval(-Double.random(in: 0...604800))
                        post.userID = user.id // Manual foreign key

                        // Create junction table entry
                        let userPostRel = UserPostRelationship(context: context)
                        userPostRel.id = UUID()
                        userPostRel.userID = user.id
                        userPostRel.postID = post.id
                        userPostRel.createdAt = Date()

                        for commentIndex in 0..<commentsPerPost {
                            let comment = ManualComment(context: context)
                            comment.id = UUID()
                            comment.text = "Comment \(commentIndex) on post \(postIndex)"
                            comment.createdAt = Date()
                            comment.postID = post.id // Manual foreign key

                            // Create junction table entry
                            let postCommentRel = PostCommentRelationship(context: context)
                            postCommentRel.id = UUID()
                            postCommentRel.postID = post.id
                            postCommentRel.commentID = comment.id
                            postCommentRel.createdAt = Date()
                        }
                    }

                    // Save periodically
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
            totalObjects += (userCount * postsPerUser) // junction table entries for user-post
            totalObjects += (userCount * postsPerUser * commentsPerPost) // junction table entries for post-comment
        }

        return totalObjects
    }

    // MARK: - Fetch Without Prefetch

    func fetchAllUsersWithoutPrefetch() async throws -> Int {
        let context = persistenceController.container.viewContext
        var postCount = 0

        try await context.perform {
            let userFetchRequest = ManualUser.fetchRequest()
            self.metricsCollector.recordQuery()

            let users = try context.fetch(userFetchRequest)

            for user in users {
                // Manual lookup: fetch posts for this user (separate query for each user)
                let postFetchRequest = ManualPost.fetchRequest()
                postFetchRequest.predicate = NSPredicate(format: "userID == %@", user.id as CVarArg)
                self.metricsCollector.recordQuery()

                let posts = try context.fetch(postFetchRequest)
                postCount += posts.count
            }
        }

        return postCount
    }

    // MARK: - Fetch With Prefetch

    func fetchAllUsersWithPrefetch() async throws -> Int {
        let context = persistenceController.container.viewContext
        var postCount = 0

        try await context.perform {
            // Fetch all users
            let userFetchRequest = ManualUser.fetchRequest()
            self.metricsCollector.recordQuery()
            let users = try context.fetch(userFetchRequest)

            // Batch fetch all posts at once (simulating prefetch)
            let userIDs = users.map { $0.id }
            let postFetchRequest = ManualPost.fetchRequest()
            postFetchRequest.predicate = NSPredicate(format: "userID IN %@", userIDs)
            self.metricsCollector.recordQuery()

            let posts = try context.fetch(postFetchRequest)
            postCount = posts.count

            // Group posts by userID for manual relationship resolution
            var postsByUser: [UUID: [ManualPost]] = [:]
            for post in posts {
                if postsByUser[post.userID] == nil {
                    postsByUser[post.userID] = []
                }
                postsByUser[post.userID]?.append(post)
            }
        }

        return postCount
    }

    // MARK: - Deep Traversal

    func performDeepTraversal() async throws -> Int {
        let context = persistenceController.container.viewContext
        var commentCount = 0

        try await context.perform {
            // Fetch all users
            let userFetchRequest = ManualUser.fetchRequest()
            self.metricsCollector.recordQuery()
            let users = try context.fetch(userFetchRequest)

            // Batch fetch all posts
            let userIDs = users.map { $0.id }
            let postFetchRequest = ManualPost.fetchRequest()
            postFetchRequest.predicate = NSPredicate(format: "userID IN %@", userIDs)
            self.metricsCollector.recordQuery()
            let posts = try context.fetch(postFetchRequest)

            // Batch fetch all comments
            let postIDs = posts.map { $0.id }
            let commentFetchRequest = ManualComment.fetchRequest()
            commentFetchRequest.predicate = NSPredicate(format: "postID IN %@", postIDs)
            self.metricsCollector.recordQuery()
            let comments = try context.fetch(commentFetchRequest)

            // Group comments by postID
            var commentsByPost: [UUID: [ManualComment]] = [:]
            for comment in comments {
                if commentsByPost[comment.postID] == nil {
                    commentsByPost[comment.postID] = []
                }
                commentsByPost[comment.postID]?.append(comment)
            }

            // Group posts by userID
            var postsByUser: [UUID: [ManualPost]] = [:]
            for post in posts {
                if postsByUser[post.userID] == nil {
                    postsByUser[post.userID] = []
                }
                postsByUser[post.userID]?.append(post)
            }

            // Traverse through the manually assembled relationships
            for user in users {
                if let userPosts = postsByUser[user.id] {
                    for post in userPosts {
                        if let postComments = commentsByPost[post.id] {
                            commentCount += postComments.count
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

            // First, find posts created after cutoff date
            let postFetchRequest = ManualPost.fetchRequest()
            postFetchRequest.predicate = NSPredicate(format: "createdAt >= %@", cutoffDate as NSDate)
            self.metricsCollector.recordQuery()

            let posts = try context.fetch(postFetchRequest)

            // Get unique user IDs from those posts
            let userIDs = Set(posts.map { $0.userID })

            // Fetch users with those IDs
            let userFetchRequest = ManualUser.fetchRequest()
            userFetchRequest.predicate = NSPredicate(format: "id IN %@", Array(userIDs))
            self.metricsCollector.recordQuery()

            let users = try context.fetch(userFetchRequest)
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
            let userFetchRequest = ManualUser.fetchRequest()
            userFetchRequest.fetchLimit = count
            self.metricsCollector.recordQuery()

            let users = try context.fetch(userFetchRequest)
            deletedCount = users.count

            let userIDs = users.map { $0.id }

            // Manual cascade: Delete related posts
            let postFetchRequest = ManualPost.fetchRequest()
            postFetchRequest.predicate = NSPredicate(format: "userID IN %@", userIDs)
            self.metricsCollector.recordQuery()
            let posts = try context.fetch(postFetchRequest)

            let postIDs = posts.map { $0.id }

            // Delete comments related to those posts
            let commentFetchRequest = ManualComment.fetchRequest()
            commentFetchRequest.predicate = NSPredicate(format: "postID IN %@", postIDs)
            self.metricsCollector.recordQuery()
            let comments = try context.fetch(commentFetchRequest)

            // Delete junction table entries
            let userPostRelFetchRequest = UserPostRelationship.fetchRequest()
            userPostRelFetchRequest.predicate = NSPredicate(format: "userID IN %@", userIDs)
            self.metricsCollector.recordQuery()
            let userPostRels = try context.fetch(userPostRelFetchRequest)

            let postCommentRelFetchRequest = PostCommentRelationship.fetchRequest()
            postCommentRelFetchRequest.predicate = NSPredicate(format: "postID IN %@", postIDs)
            self.metricsCollector.recordQuery()
            let postCommentRels = try context.fetch(postCommentRelFetchRequest)

            // Delete all objects in correct order
            for comment in comments {
                context.delete(comment)
            }
            for postCommentRel in postCommentRels {
                context.delete(postCommentRel)
            }
            for post in posts {
                context.delete(post)
            }
            for userPostRel in userPostRels {
                context.delete(userPostRel)
            }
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
            // Delete all entities (no automatic cascade, must do manually)
            let entities = ["PostCommentRelationship", "UserPostRelationship", "ManualComment", "ManualPost", "ManualUser"]

            for entityName in entities {
                let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: entityName)
                let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
                try context.execute(deleteRequest)
            }

            try context.save()
        }
    }

    // MARK: - Get Object Counts

    func getObjectCounts() async throws -> (users: Int, posts: Int, comments: Int) {
        let context = persistenceController.container.viewContext

        return try await context.perform {
            let userCount = try self.countObjects(for: ManualUser.self, in: context)
            let postCount = try self.countObjects(for: ManualPost.self, in: context)
            let commentCount = try self.countObjects(for: ManualComment.self, in: context)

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
