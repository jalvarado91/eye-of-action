import Foundation
import UIKit

/// Manages the state of a single drawing practice session.
///
/// Runs on the main thread. The timer fires on the main run loop.
@MainActor
final class SessionViewModel: ObservableObject {
    @Published private(set) var currentPoseIndex: Int = 0
    @Published private(set) var secondsRemaining: Int
    @Published private(set) var isComplete: Bool = false

    let config: SessionConfig
    private let poses: [Pose]
    private var timer: Timer?
    private var sessionStartTime: Date?

    init(config: SessionConfig) {
        self.config = config
        self.poses = allPoses.shuffled()
        self.secondsRemaining = config.duration
    }

    // MARK: - Computed

    var poseCount: Int { poses.count }

    var currentPose: Pose { poses[currentPoseIndex] }

    var result: SessionResult {
        SessionResult(
            posesCompleted: currentPoseIndex,
            totalDuration: sessionStartTime.map { Date().timeIntervalSince($0) } ?? 0
        )
    }

    // MARK: - Session Control

    func start() {
        sessionStartTime = Date()
        secondsRemaining = config.duration
        scheduleTimer()
    }

    func stop() {
        timer?.invalidate()
        timer = nil
    }

    func advancePose() {
        let next = currentPoseIndex + 1
        if next >= poses.count {
            endSession()
        } else {
            currentPoseIndex = next
            secondsRemaining = config.duration
        }
    }

    // MARK: - Private

    private func scheduleTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self else { return }
            if self.secondsRemaining > 0 {
                self.secondsRemaining -= 1
            } else {
                self.advancePose()
            }
        }
    }

    private func endSession() {
        stop()
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        isComplete = true
    }
}
