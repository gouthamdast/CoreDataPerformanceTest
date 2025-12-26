import Foundation

protocol PerformanceTest {
    var name: String { get }
    var description: String { get }

    func execute(using manager: DataManagerProtocol) async throws -> Int
}
