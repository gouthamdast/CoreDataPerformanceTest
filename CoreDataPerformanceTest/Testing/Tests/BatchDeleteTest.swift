import Foundation

struct BatchDeleteTest: PerformanceTest {
    let name = "Batch Delete"
    let description = "Delete 50 users with all related posts and comments (cascade delete)"

    let userCount: Int

    init(userCount: Int = 50) {
        self.userCount = userCount
    }

    func execute(using manager: DataManagerProtocol) async throws -> Int {
        return try await manager.batchDeleteUsers(count: userCount)
    }
}
