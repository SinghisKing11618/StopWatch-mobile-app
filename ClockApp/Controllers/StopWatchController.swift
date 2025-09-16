import Foundation
import Combine

@MainActor
final class StopwatchController: ObservableObject {
    // MARK: - Models
    @Published private(set) var stopwatch = StopWatch()
    @Published private(set) var lapStore = LapStorage()

    // MARK: - Presentation
    @Published private(set) var elapsedDisplay: String = "00:00:000"
    @Published private(set) var isRunning: Bool = false
    var startStopTitle: String { isRunning ? "Stop" : "Start" }
    var totalLapDisplay: String { TimeFormatting.mmSSms(lapStore.totalTime) }

    // MARK: - Timer
    private var timer: Timer?

    // MARK: - Intents
    func toggleStartStop() {
        if isRunning {
            stopwatch.stop()
            stopTimer()
        } else {
            stopwatch.start()
            startTimer()
        }
        isRunning = stopwatch.isRunning
        refreshDisplay()
    }

    func reset() {
        stopwatch.reset()
        stopTimer()
        isRunning = false
        refreshDisplay()
    }

    func saveLap(name: String? = nil) {
        lapStore.addLap(elapsed: stopwatch.elapsed(), named: name)
    }

    func deleteLap(id: UUID) {
        lapStore.removeLap(id: id)
    }

    func deleteLap(at offsets: IndexSet) {
        // Convert IndexSet to IDs to respect LapStore API
        for i in offsets {
            guard i < lapStore.laps.count else { continue }
            let id = lapStore.laps[i].id
            lapStore.removeLap(id: id)
        }
    }

    // MARK: - Private
    private func startTimer() {
        guard timer == nil else { return }
        // 10ms tick for smooth MM:SS:ms updates
        timer = Timer.scheduledTimer(withTimeInterval: 0.01, repeats: true) { [weak self] _ in
            self?.refreshDisplay()
        }
        if let t = timer {
            RunLoop.main.add(t, forMode: .common)
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    private func refreshDisplay() {
        elapsedDisplay = TimeFormatting.mmSSms(stopwatch.elapsed())
    }

    deinit { timer?.invalidate() }
}
