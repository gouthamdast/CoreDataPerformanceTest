import Foundation

struct InsertTest: PerformanceTest {
    let name = "Insert Test"
    let description = "Create 100 users, each with 10 posts, each post with 5 comments (6,100 total objects)"

    let userCount: Int
    let postsPerUser: Int
    let commentsPerPost: Int

    init(userCount: Int = 100, postsPerUser: Int = 10, commentsPerPost: Int = 5) {
        self.userCount = userCount
        self.postsPerUser = postsPerUser
        self.commentsPerPost = commentsPerPost
    }

    func execute(using manager: DataManagerProtocol) async throws -> Int {
        return try await manager.insertTestData(
            userCount: userCount,
            postsPerUser: postsPerUser,
            commentsPerPost: commentsPerPost
        )
    }
}
