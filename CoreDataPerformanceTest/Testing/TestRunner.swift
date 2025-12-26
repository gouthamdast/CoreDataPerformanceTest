import Foundation

class TestRunner {
    private let metricsCollector: MetricsCollector

    init(metricsCollector: MetricsCollector) {
        self.metricsCollector = metricsCollector
    }

    func runTest(_ test: PerformanceTest, using manager: DataManagerProtocol, mode: TestMode) async throws -> TestResult {
        // Start metrics collection
        metricsCollector.startCollecting()

        // Execute the test
        let resultValue = try await test.execute(using: manager)

        // Get final object counts
        let counts = try await manager.getObjectCounts()
        let totalObjects = counts.users + counts.posts + counts.comments

        // Stop metrics collection
        let metrics = metricsCollector.stopCollecting(objectCount: totalObjects)

        // Build result
        return TestResult(
            testName: test.name,
            mode: mode,
            executionTime: metrics.executionTime,
            memoryUsed: metrics.memoryUsed,
            peakMemory: metrics.peakMemory,
            queryCount: metrics.queryCount,
            objectCount: metrics.objectCount,
            timestamp: Date(),
            details: "\(test.description): \(resultValue)"
        )
    }
}
