// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ProgressiveOverload",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "ProgressiveOverload",
            targets: ["ProgressiveOverload"]),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "ProgressiveOverload"),
        .testTarget(
            name: "ProgressiveOverloadTests",
            dependencies: ["ProgressiveOverload"]
        ),
    ]
)
