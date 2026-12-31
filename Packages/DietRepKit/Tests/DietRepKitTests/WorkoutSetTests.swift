// @relation(TEST-SET-001, scope=file)
import Testing

@testable import DietRepKit

struct WorkoutSetTests {
    let defaultSet = WorkoutSet(weight: Kilograms(20), repetitions: 10)

    @Test func prefillsPreviousSets() {
        let previousSets = [WorkoutSet(weight: Kilograms(50), repetitions: 8)]

        let prefilledSets = makePrefilledSets(previous: previousSets, defaultSet: defaultSet)

        #expect(prefilledSets == previousSets)
    }

    @Test func prefillsDefaultSetWithoutHistory() {
        let prefilledSets = makePrefilledSets(previous: [], defaultSet: defaultSet)

        #expect(prefilledSets == [defaultSet])
    }
}
