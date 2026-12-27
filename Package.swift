// swift-tools-version: 6.1

import PackageDescription

let package = Package(
  name: "ProgressiveOverload",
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
