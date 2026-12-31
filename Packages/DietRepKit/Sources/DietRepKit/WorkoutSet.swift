/// One set of a weight-training exercise.
public struct WorkoutSet: Hashable, Sendable {
    public let weight: Kilograms
    public let repetitions: Int

    public init(weight: Kilograms, repetitions: Int) {
        self.weight = weight
        self.repetitions = repetitions
    }
}

/// Returns the sets to prefill for the next session of an exercise.
///
/// The app shows the previous session's sets so that the user only taps
/// "set done" when nothing changes. An exercise with no history gets the
/// given default set.
public func makePrefilledSets(previous: [WorkoutSet], defaultSet: WorkoutSet) -> [WorkoutSet] {
    previous.isEmpty ? [defaultSet] : previous
}
