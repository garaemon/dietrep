/// The logic of DietRep that does not depend on the UI or on Apple services.
public enum DietRepKit {
    /// The version of the package, which matches the app's marketing version.
    public static let version = "0.1.0"

    /// Returns the app name and version to show on screen, such as "DietRep 0.1.0".
    public static func makeVersionLabel() -> String {
        "DietRep \(version)"
    }
}
