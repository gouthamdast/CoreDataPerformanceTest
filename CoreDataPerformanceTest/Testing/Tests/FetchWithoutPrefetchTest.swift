import Foundation

struct FetchWithoutPrefetchTest: PerformanceTest {
    let name = "Fetch Without Prefetch"
    let description = "Fetch all users and iterate through their posts (triggers relationship faulting)"

    func execute(using manager: DataManagerProtocol) async throws -> Int {
        return try await manager.fetchAllUsersWithoutPrefetch()
    }
}
