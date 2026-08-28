// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WeatherKit",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "WeatherKit", targets: ["WeatherKit"])
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-log.git", from: "1.5.4")
    ],
    targets: [
        .target(name: "WeatherKit", dependencies: [
            .product(name: "Logging", package: "swift-log")
        ])
    ]
)
