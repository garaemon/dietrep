/// A body or barbell weight in kilograms.
public struct Kilograms: Hashable, Comparable, Sendable {
    public let value: Double

    public init(_ value: Double) {
        self.value = value
    }

    public static func < (lhs: Kilograms, rhs: Kilograms) -> Bool {
        lhs.value < rhs.value
    }
}

/// An amount of food or exercise energy in kilocalories.
public struct Kilocalories: Hashable, Comparable, Sendable {
    public let value: Double

    public init(_ value: Double) {
        self.value = value
    }

    public static func < (lhs: Kilocalories, rhs: Kilocalories) -> Bool {
        lhs.value < rhs.value
    }

    public static func + (lhs: Kilocalories, rhs: Kilocalories) -> Kilocalories {
        Kilocalories(lhs.value + rhs.value)
    }

    public static func - (lhs: Kilocalories, rhs: Kilocalories) -> Kilocalories {
        Kilocalories(lhs.value - rhs.value)
    }
}

/// A treadmill or bike speed in kilometers per hour.
public struct KilometersPerHour: Hashable, Sendable {
    public let value: Double

    public init(_ value: Double) {
        self.value = value
    }
}

/// A treadmill incline as a percentage of grade, from 0 to 100.
public struct InclinePercent: Hashable, Sendable {
    public let value: Double

    public init(_ value: Double) {
        self.value = value
    }
}
