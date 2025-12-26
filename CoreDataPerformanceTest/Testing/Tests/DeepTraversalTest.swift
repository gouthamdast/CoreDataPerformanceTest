import Foundation

struct DeepTraversalTest: PerformanceTest {
    let name = "Deep Traversal"
    let description = "Traverse through all users -> posts -> comments in nested loops"

    func execute(using manager: DataManagerProtocol) async throws -> Int {
        return try await manager.performDeepTraversal()
    }
}
