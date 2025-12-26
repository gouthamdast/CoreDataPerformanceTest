import Foundation

struct FilteredFetchTest: PerformanceTest {
    let name = "Filtered Fetch"
    let description = "Fetch users with posts created in the last 7 days using predicates"

    let daysAgo: Int

    init(daysAgo: Int = 7) {
        self.daysAgo = daysAgo
    }

    func execute(using manager: DataManagerProtocol) async throws -> Int {
        return try await manager.fetchFilteredUsers(daysAgo: daysAgo)
    }
}
