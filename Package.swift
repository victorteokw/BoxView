// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "BoxView",
    platforms: [.macOS(.v26)],
    products: [
        .library(
            name: "BoxView",
            targets: ["BoxView"]
        ),
    ],
    targets: [
        .target(name: "BoxView")
    ],
    swiftLanguageModes: [.v6]
)
