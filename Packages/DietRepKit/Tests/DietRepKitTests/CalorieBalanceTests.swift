// @relation(TEST-KCAL-001, scope=file)
import Testing

@testable import DietRepKit

struct CalorieBalanceTests {
    @Test func remainingAddsExerciseToTarget() {
        let balance = CalorieBalance(
            target: Kilocalories(2100), eaten: Kilocalories(1500), burnedByExercise: Kilocalories(200))

        #expect(balance.remaining == Kilocalories(800))
    }

    @Test func isOverTargetWhenEatenExceedsBudget() {
        let balance = CalorieBalance(
            target: Kilocalories(2100), eaten: Kilocalories(2400), burnedByExercise: Kilocalories(100))

        #expect(balance.isWithinTarget == false)
    }
}
