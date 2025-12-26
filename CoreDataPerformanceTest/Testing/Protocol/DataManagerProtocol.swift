import Foundation

/// Unified protocol for both Core Data and Manual data management implementations
protocol DataManagerProtocol {

    /// Insert test data with specified counts
    /// - Parameters:
    ///   - userCount: Number of users to create
    ///   - postsPerUser: Number of posts per user
    ///   - commentsPerPost: Number of comments per post
    /// - Returns: Total number of objects created
    func insertTestData(userCount: Int, postsPerUser: Int, commentsPerPost: Int) async throws -> Int

    /// Fetch all users and iterate through their posts without prefetching (triggers faulting)
    /// - Returns: Number of posts accessed
    func fetchAllUsersWithoutPrefetch() async throws -> Int

    /// Fetch all users and iterate through their posts WITH relationship prefetching
    /// - Returns: Number of posts accessed
    func fetchAllUsersWithPrefetch() async throws -> Int

    /// Perform deep traversal through users -> posts -> comments
    /// - Returns: Number of comments accessed
    func performDeepTraversal() async throws -> Int

    /// Fetch users with posts created in the last N days
    /// - Parameter daysAgo: Number of days to look back
    /// - Returns: Number of users found
    func fetchFilteredUsers(daysAgo: Int) async throws -> Int

    /// Batch delete N users with all related data (cascade delete)
    /// - Parameter count: Number of users to delete
    /// - Returns: Number of users deleted
    func batchDeleteUsers(count: Int) async throws -> Int

    /// Reset all data (delete everything)
    func resetAllData() async throws

    /// Get current object counts for all entity types
    /// - Returns: Tuple with counts for users, posts, and comments
    func getObjectCounts() async throws -> (users: Int, posts: Int, comments: Int)
}
