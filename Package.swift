// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SR66StringOperators",
    products: [
        .library(
            name: "SR66StringOperators",
            targets: ["SR66StringOperators"]
        ),
    ],
    targets: [
        .target(
            name: "SR66StringOperators"
        ),
    ],
    swiftLanguageModes: [.v6]
)
