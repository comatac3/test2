// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "WebAppHybrid",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "WebAppHybrid",
            targets: ["WebAppHybrid"]
        )
    ],
    targets: [
        .target(
            name: "WebAppHybrid",
            path: "Sources"
        )
    ]
)
