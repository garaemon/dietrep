// @relation(TEST-CARDIO-001, scope=file)
import Testing

@testable import DietRepKit

struct CardioEnergyTests {
    let bodyWeight = Kilograms(75)

    @Test func estimatesWalkingOnIncline() {
        let segment = CardioSegment(
            speed: KilometersPerHour(6.0), incline: InclinePercent(8), duration: 20 * 60)

        let energy = estimateTreadmillEnergy(segment: segment, bodyWeight: bodyWeight)

        // 0.1 * 100 + 1.8 * 100 * 0.08 + 3.5 = 27.9 ml/kg/min of oxygen.
        #expect(abs(energy.value - 209.25) < 0.01)
    }

    @Test func estimatesRunningOnFlat() {
        let segment = CardioSegment(
            speed: KilometersPerHour(9.0), incline: InclinePercent(0), duration: 10 * 60)

        let energy = estimateTreadmillEnergy(segment: segment, bodyWeight: bodyWeight)

        // 0.2 * 150 + 3.5 = 33.5 ml/kg/min of oxygen.
        #expect(abs(energy.value - 125.625) < 0.01)
    }
}
