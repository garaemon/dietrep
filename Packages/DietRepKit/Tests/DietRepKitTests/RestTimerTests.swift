// @relation(TEST-REST-001, TEST-REST-002, scope=file)
import Foundation
import Testing

@testable import DietRepKit

struct RestTimerTests {
    let startTime = Date(timeIntervalSinceReferenceDate: 0)

    @Test func startingRunsForGivenDuration() {
        let timer = RestTimer().starting(duration: 90, now: startTime)

        #expect(timer.remainingSeconds(now: startTime) == 90)
    }

    @Test func updatedFinishesAfterEndTime() {
        let timer = RestTimer().starting(duration: 60, now: startTime)

        let laterTimer = timer.updated(now: startTime.addingTimeInterval(61))

        #expect(laterTimer.state == .finished)
    }

    @Test func updatedKeepsRunningBeforeEndTime() {
        let timer = RestTimer().starting(duration: 60, now: startTime)

        let laterTimer = timer.updated(now: startTime.addingTimeInterval(30))

        #expect(laterTimer.remainingSeconds(now: startTime.addingTimeInterval(30)) == 30)
    }

    @Test func adjustingMovesEndTime() {
        let timer = RestTimer().starting(duration: 60, now: startTime)

        let extendedTimer = timer.adjusting(by: 15)

        #expect(extendedTimer.remainingSeconds(now: startTime) == 75)
    }

    @Test func adjustingIdleTimerDoesNothing() {
        let idleTimer = RestTimer()

        #expect(idleTimer.adjusting(by: 15) == idleTimer)
    }

    @Test func remainingSecondsIsZeroWhenIdle() {
        #expect(RestTimer().remainingSeconds(now: startTime) == 0)
    }
}
