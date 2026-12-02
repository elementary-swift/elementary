// swift-tools-version: 6.2
import PackageDescription

let swiftSettings: [SwiftSetting] = [
    .enableUpcomingFeature("ExistentialAny")
]

let package = Package(
    name: "elementary",
    platforms: [
        .macOS(.v14),
        .iOS(.v15),
        .tvOS(.v17),
        .watchOS(.v10),
    ],
    products: [
        .library(
            name: "Elementary",
            targets: ["Elementary"]
        )
    ],
    targets: [
        .target(
            name: "Elementary",
            swiftSettings: swiftSettings
        ),
        .executableTarget(
            name: "EmbeddedRendering",
            dependencies: ["Elementary"],
            path: "Tests/EmbeddedRendering",
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "ElementaryTests",
            dependencies: ["Elementary"],
            swiftSettings: swiftSettings
        ),
    ]
)
