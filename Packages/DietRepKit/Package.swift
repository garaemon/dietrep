// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "DietRepKit",
    platforms: [.iOS(.v26), .macOS(.v26)],
    products: [
        .library(name: "DietRepKit", targets: ["DietRepKit"])
    ],
    targets: [
        .target(name: "DietRepKit"),
        .testTarget(name: "DietRepKitTests", dependencies: ["DietRepKit"]),
    ]
)
