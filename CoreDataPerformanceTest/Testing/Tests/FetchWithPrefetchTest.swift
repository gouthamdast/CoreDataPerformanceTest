import Foundation

struct FetchWithPrefetchTest: PerformanceTest {
    let name = "Fetch With Prefetch"
    let description = "Fetch all users with relationship prefetching enabled"

    func execute(using manager: DataManagerProtocol) async throws -> Int {
        return try await manager.fetchAllUsersWithPrefetch()
    }
}
