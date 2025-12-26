import Foundation

enum TestMode: String, Codable {
    case coreData = "Core Data"
    case manual = "Manual"
}

struct TestResult: Identifiable, Codable {
    let id: UUID
    let testName: String
    let mode: TestMode
    let executionTime: TimeInterval
    let memoryUsed: UInt64
    let peakMemory: UInt64
    let queryCount: Int
    let objectCount: Int
    let timestamp: Date
    let details: String?

    init(
        id: UUID = UUID(),
        testName: String,
        mode: TestMode,
        executionTime: TimeInterval,
        memoryUsed: UInt64,
        peakMemory: UInt64,
        queryCount: Int,
        objectCount: Int,
        timestamp: Date = Date(),
        details: String? = nil
    ) {
        self.id = id
        self.testName = testName
        self.mode = mode
        self.executionTime = executionTime
        self.memoryUsed = memoryUsed
        self.peakMemory = peakMemory
        self.queryCount = queryCount
        self.objectCount = objectCount
        self.timestamp = timestamp
        self.details = details
    }

    var formattedExecutionTime: String {
        String(format: "%.3f s", executionTime)
    }

    var formattedMemory: String {
        ByteCountFormatter.string(fromByteCount: Int64(memoryUsed), countStyle: .memory)
    }

    var formattedPeakMemory: String {
        ByteCountFormatter.string(fromByteCount: Int64(peakMemory), countStyle: .memory)
    }
}
