import Foundation

/// One segment of a cardio session at a constant speed and incline.
public struct CardioSegment: Hashable, Sendable {
    public let speed: KilometersPerHour
    public let incline: InclinePercent
    public let duration: TimeInterval

    public init(speed: KilometersPerHour, incline: InclinePercent, duration: TimeInterval) {
        self.speed = speed
        self.incline = incline
        self.duration = duration
    }
}

/// Estimates the energy that a treadmill segment burns.
///
/// Uses the ACSM metabolic equations for walking, which hold for speeds up
/// to about 6.4 km/h, and for running above that speed.
/// Source: ACSM's Guidelines for Exercise Testing and Prescription.
public func estimateTreadmillEnergy(segment: CardioSegment, bodyWeight: Kilograms) -> Kilocalories {
    let metersPerMinute = segment.speed.value * 1000 / 60
    let grade = segment.incline.value / 100
    let isRunning = segment.speed.value > 6.4
    let horizontalCost = isRunning ? 0.2 : 0.1
    let verticalCost = isRunning ? 0.9 : 1.8
    let restingOxygen = 3.5
    let oxygenPerKilogramMinute =
        horizontalCost * metersPerMinute + verticalCost * metersPerMinute * grade + restingOxygen
    let litersOfOxygen = oxygenPerKilogramMinute * bodyWeight.value * (segment.duration / 60) / 1000
    let kilocaloriesPerLiterOfOxygen = 5.0
    return Kilocalories(litersOfOxygen * kilocaloriesPerLiterOfOxygen)
}
