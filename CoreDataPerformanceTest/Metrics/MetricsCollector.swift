import Foundation

class MetricsCollector {
    private let timeMetric = TimeMetric()
    private let memoryMetric = MemoryMetric()
    private var queryCount = 0
    private var isCollecting = false

    func startCollecting() {
        guard !isCollecting else { return }
        isCollecting = true
        queryCount = 0
        timeMetric.start()
        memoryMetric.start()
    }

    func stopCollecting(objectCount: Int = 0) -> MetricsSnapshot {
        guard isCollecting else {
            return MetricsSnapshot(
                executionTime: 0,
                memoryUsed: 0,
                peakMemory: 0,
                queryCount: 0,
                objectCount: 0
            )
        }

        isCollecting = false
        let executionTime = timeMetric.stop()
        let memory = memoryMetric.stop()

        return MetricsSnapshot(
            executionTime: executionTime,
            memoryUsed: memory.current,
            peakMemory: memory.peak,
            queryCount: queryCount,
            objectCount: objectCount
        )
    }

    func recordQuery() {
        guard isCollecting else { return }
        queryCount += 1
    }

    func recordQueries(_ count: Int) {
        guard isCollecting else { return }
        queryCount += count
    }

    func getCurrentMemory() -> UInt64 {
        return memoryMetric.getCurrentMemoryUsage()
    }

    func getCurrentSnapshot() -> (memory: UInt64, queries: Int, elapsed: TimeInterval) {
        return (
            memory: memoryMetric.getCurrentMemoryUsage(),
            queries: queryCount,
            elapsed: isCollecting ? CFAbsoluteTimeGetCurrent() - timeMetric.elapsedTime : 0
        )
    }
}
