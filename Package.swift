// swift-tools-version: 6.4

import PackageDescription

let package = Package(
  name: "ProgressiveOverload",
  platforms: [
    .iOS(.v26),
    .macOS(.v26),
    .tvOS(.v26),
    .watchOS(.v26),
  ],
  products: [
    .library(
      name: "ProgressiveOverload",
      targets: ["ProgressiveOverload"])
  ],
  dependencies: [
    .package(url: "https://github.com/apple/swift-algorithms", from: "1.2.1")
  ],
  targets: [
    .target(
      name: "ProgressiveOverload",
      dependencies: [
        .product(name: "Algorithms", package: "swift-algorithms")
      ]),
    .testTarget(
      name: "ProgressiveOverloadTests",
      dependencies: ["ProgressiveOverload"]
    ),
  ]
)
