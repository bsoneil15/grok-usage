// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GrokUsage",
    platforms: [
        .macOS(.v14),
    ],
    products: [
        .library(name: "GrokUsageCore", targets: ["GrokUsageCore"]),
        .executable(name: "GrokUsage", targets: ["GrokUsage"]),
    ],
    targets: [
        .target(
            name: "GrokUsageCore",
            path: "Sources/GrokUsageCore"
        ),
        .executableTarget(
            name: "GrokUsage",
            dependencies: ["GrokUsageCore"],
            path: "Sources/GrokUsage",
            linkerSettings: [
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("SwiftUI", .when(platforms: [.macOS])),
                .linkedFramework("Security", .when(platforms: [.macOS])),
            ]
        ),
        .testTarget(
            name: "GrokUsageCoreTests",
            dependencies: ["GrokUsageCore"],
            path: "Tests/GrokUsageCoreTests"
        ),
    ]
)
