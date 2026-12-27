// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorNativeSettings",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorNativeSettings",
            targets: ["NativeSettingsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "NativeSettingsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/NativeSettingsPlugin"),
        .testTarget(
            name: "NativeSettingsPluginTests",
            dependencies: ["NativeSettingsPlugin"],
            path: "ios/Tests/NativeSettingsPluginTests")
    ]
)
