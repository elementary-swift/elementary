// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Embedded",
    platforms: [
        .macOS(.v14)
    ],
    dependencies: [
        .package(path: "../../")
    ],
    targets: [
        .executableTarget(
            name: "App",
            dependencies: [
                .product(name: "Elementary", package: "elementary")
            ]
        )
    ]
)
