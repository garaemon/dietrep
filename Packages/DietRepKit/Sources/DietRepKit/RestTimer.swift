import Foundation

/// The state of the rest timer between two sets.
public enum RestTimerState: Hashable, Sendable {
    case idle
    case running(endsAt: Date)
    case finished
}

/// Counts down the rest between sets.
///
/// The timer stores the end time instead of a remaining count, so that it
/// stays correct while the app is suspended in the background.
public struct RestTimer: Hashable, Sendable {
    public let state: RestTimerState

    public init(state: RestTimerState = .idle) {
        self.state = state
    }

    /// Returns a timer that runs for `duration` seconds from `now`.
    public func starting(duration: TimeInterval, now: Date) -> RestTimer {
        RestTimer(state: .running(endsAt: now.addingTimeInterval(duration)))
    }

    /// Returns a timer with its end moved by `delta` seconds. Has no effect unless running.
    public func adjusting(by delta: TimeInterval) -> RestTimer {
        guard case .running(let endsAt) = state else {
            return self
        }
        return RestTimer(state: .running(endsAt: endsAt.addingTimeInterval(delta)))
    }

    /// Returns the timer as seen at `now`, finished once the end time has passed.
    public func updated(now: Date) -> RestTimer {
        guard case .running(let endsAt) = state, now >= endsAt else {
            return self
        }
        return RestTimer(state: .finished)
    }

    /// Returns the seconds left at `now`, or zero when the timer is not running.
    public func remainingSeconds(now: Date) -> TimeInterval {
        guard case .running(let endsAt) = state else {
            return 0
        }
        return max(0, endsAt.timeIntervalSince(now))
    }
}
