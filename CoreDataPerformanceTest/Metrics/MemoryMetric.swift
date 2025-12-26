import Foundation
import Darwin

class MemoryMetric {
    private var initialMemory: UInt64 = 0
    private var peakMemory: UInt64 = 0

    func start() {
        initialMemory = getCurrentMemoryUsage()
        peakMemory = initialMemory
    }

    func updatePeak() {
        let current = getCurrentMemoryUsage()
        if current > peakMemory {
            peakMemory = current
        }
    }

    func stop() -> (current: UInt64, peak: UInt64) {
        updatePeak()
        let current = getCurrentMemoryUsage()

        // Use saturating subtraction to prevent underflow
        let currentDelta = current > initialMemory ? current - initialMemory : 0
        let peakDelta = peakMemory > initialMemory ? peakMemory - initialMemory : 0

        return (current: currentDelta, peak: peakDelta)
    }

    func getCurrentMemoryUsage() -> UInt64 {
        var info = mach_task_basic_info()
        var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size) / 4

        let kerr: kern_return_t = withUnsafeMutablePointer(to: &info) {
            $0.withMemoryRebound(to: integer_t.self, capacity: 1) {
                task_info(
                    mach_task_self_,
                    task_flavor_t(MACH_TASK_BASIC_INFO),
                    $0,
                    &count
                )
            }
        }

        guard kerr == KERN_SUCCESS else {
            return 0
        }

        return info.resident_size
    }

    func getMemorySnapshot() -> (current: UInt64, peak: UInt64) {
        updatePeak()
        return (current: getCurrentMemoryUsage(), peak: peakMemory)
    }
}
