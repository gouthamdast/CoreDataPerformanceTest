import Foundation
import SwiftUI
import Combine

@MainActor
class TestViewModel: ObservableObject {
    @Published var selectedMode: TestMode = .coreData
    @Published var currentMetrics: MetricsSnapshot?
    @Published var testResults: [TestResult] = []
    @Published var isRunningTest: Bool = false
    @Published var currentTestName: String = ""
    @Published var errorMessage: String?
    @Published var currentMemoryUsage: String = "0 MB"

    private let metricsCollector = MetricsCollector()
    private var coreDataManager: CoreDataManager?
    private var manualDataManager: ManualDataManager?
    private var testRunner: TestRunner?
    private var memoryTimer: Timer?

    private let persistenceController = PersistenceController.shared

    init() {
        setupManagers()
        loadResults()
        startMemoryMonitoring()
    }

    deinit {
        memoryTimer?.invalidate()
    }

    private func startMemoryMonitoring() {
        // Update memory every 500ms
        memoryTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            let memory = self.metricsCollector.getCurrentMemory()
            Task { @MainActor in
                self.currentMemoryUsage = self.formatMemory(memory)
            }
        }
        RunLoop.main.add(memoryTimer!, forMode: .common)

        // Initial update
        updateMemoryUsage()
    }

    private func updateMemoryUsage() {
        let memory = metricsCollector.getCurrentMemory()
        currentMemoryUsage = formatMemory(memory)
    }

    private func formatMemory(_ bytes: UInt64) -> String {
        let mb = Double(bytes) / 1_048_576.0
        if mb >= 1.0 {
            return String(format: "%.1f MB", mb)
        } else {
            let kb = Double(bytes) / 1_024.0
            return String(format: "%.0f KB", kb)
        }
    }

    private func setupManagers() {
        coreDataManager = CoreDataManager(
            persistenceController: persistenceController,
            metricsCollector: metricsCollector
        )
        manualDataManager = ManualDataManager(
            persistenceController: persistenceController,
            metricsCollector: metricsCollector
        )
        testRunner = TestRunner(metricsCollector: metricsCollector)
    }

    private var currentManager: DataManagerProtocol {
        selectedMode == .coreData ? coreDataManager! : manualDataManager!
    }

    // MARK: - Test Execution

    func runTest(_ test: PerformanceTest) async {
        isRunningTest = true
        currentTestName = test.name
        errorMessage = nil

        do {
            let result = try await testRunner!.runTest(test, using: currentManager, mode: selectedMode)
            testResults.insert(result, at: 0)
            currentMetrics = MetricsSnapshot(
                executionTime: result.executionTime,
                memoryUsed: result.memoryUsed,
                peakMemory: result.peakMemory,
                queryCount: result.queryCount,
                objectCount: result.objectCount
            )
            saveResults()
        } catch {
            errorMessage = "Test failed: \(error.localizedDescription)"
        }

        isRunningTest = false
        currentTestName = ""
    }

    // MARK: - Individual Test Methods

    func runInsertTest() async {
        await runTest(InsertTest())
    }

    func runFetchWithoutPrefetchTest() async {
        await runTest(FetchWithoutPrefetchTest())
    }

    func runFetchWithPrefetchTest() async {
        await runTest(FetchWithPrefetchTest())
    }

    func runDeepTraversalTest() async {
        await runTest(DeepTraversalTest())
    }

    func runFilteredFetchTest() async {
        await runTest(FilteredFetchTest())
    }

    func runBatchDeleteTest() async {
        await runTest(BatchDeleteTest())
    }

    // MARK: - Data Management

    func resetAllData() async {
        isRunningTest = true
        currentTestName = "Resetting Data"
        errorMessage = nil

        do {
            try await currentManager.resetAllData()
            currentMetrics = nil
        } catch {
            errorMessage = "Reset failed: \(error.localizedDescription)"
        }

        isRunningTest = false
        currentTestName = ""
    }

    func clearResults() {
        testResults.removeAll()
        saveResults()
    }

    // MARK: - Persistence

    private func saveResults() {
        if let encoded = try? JSONEncoder().encode(testResults) {
            UserDefaults.standard.set(encoded, forKey: "testResults")
        }
    }

    private func loadResults() {
        if let data = UserDefaults.standard.data(forKey: "testResults"),
           let decoded = try? JSONDecoder().decode([TestResult].self, from: data) {
            testResults = decoded
        }
    }

    // MARK: - Current Memory

    func getCurrentMemoryUsage() -> String {
        let memory = metricsCollector.getCurrentMemory()
        return ByteCountFormatter.string(fromByteCount: Int64(memory), countStyle: .memory)
    }
}
