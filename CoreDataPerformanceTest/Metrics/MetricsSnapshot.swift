import Foundation

struct MetricsSnapshot {
    let executionTime: TimeInterval
    let memoryUsed: UInt64
    let peakMemory: UInt64
    let queryCount: Int
    let objectCount: Int

    var formattedExecutionTime: String {
        String(format: "%.3f s", executionTime)
    }

    var formattedMemoryUsed: String {
        ByteCountFormatter.string(fromByteCount: Int64(memoryUsed), countStyle: .memory)
    }

    var formattedPeakMemory: String {
        ByteCountFormatter.string(fromByteCount: Int64(peakMemory), countStyle: .memory)
    }
}
