import Foundation

class TimeMetric {
    private var startTime: CFAbsoluteTime = 0
    private var endTime: CFAbsoluteTime = 0

    func start() {
        startTime = CFAbsoluteTimeGetCurrent()
    }

    func stop() -> TimeInterval {
        endTime = CFAbsoluteTimeGetCurrent()
        return endTime - startTime
    }

    var elapsedTime: TimeInterval {
        return endTime - startTime
    }
}
