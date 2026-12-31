/// The calories eaten and burned on one day against the daily target.
public struct CalorieBalance: Hashable, Sendable {
    public let target: Kilocalories
    public let eaten: Kilocalories
    public let burnedByExercise: Kilocalories

    public init(target: Kilocalories, eaten: Kilocalories, burnedByExercise: Kilocalories) {
        self.target = target
        self.eaten = eaten
        self.burnedByExercise = burnedByExercise
    }

    /// The calories left to eat today. Negative when the user ate past the target.
    public var remaining: Kilocalories {
        target + burnedByExercise - eaten
    }

    /// Whether the day stays within the target, counting exercise.
    public var isWithinTarget: Bool {
        remaining.value >= 0
    }
}
