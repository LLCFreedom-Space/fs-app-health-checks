// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "fs-app-health-checks",
    platforms: [
        .macOS(.v15)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(name: "HealthChecks", targets: ["HealthChecks"]),
        .library(name: "HealthChecksMocks", targets: ["HealthChecksMocks"]),
    ],
    dependencies: [
        // 💧 A server-side Swift web framework.
        .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0"),
        // 🖋 Swift ORM (queries, models, and relations) for NoSQL and SQL databases.
        .package(url: "https://github.com/vapor/fluent.git", from: "4.5.0"),
        // 🐘 Swift ORM (queries, models, relations, etc) built on PostgreSQL.
        .package(url: "https://github.com/vapor/fluent-postgres-driver.git", from: "2.4.0"),
        // 🐈 MongoDB driver based on Swift NIO.
        .package(url: "https://github.com/orlandos-nl/MongoKitten.git", from: "7.16.3"),
        // 📄 Swift-DocC plugin for generating documentation.
        .package(url: "https://github.com/apple/swift-docc-plugin.git", from: "1.0.0"),
        .package(url: "https://github.com/vapor/valkey.git", from: "1.2.0"),
        .package(url: "https://github.com/valkey-io/valkey-swift.git", from: "1.0.0"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "HealthChecks",
            dependencies: [
                .product(name: "Vapor", package: "vapor"),
                .product(name: "Fluent", package: "fluent"),
                .product(name: "FluentPostgresDriver", package: "fluent-postgres-driver"),
                .product(name: "MongoKitten", package: "MongoKitten"),
                .product(name: "VaporValkey", package: "valkey"),
                .product(name: "Valkey", package: "valkey-swift")
            ]
        ),
        .target(
            name: "HealthChecksMocks",
            dependencies: [
                .target(name: "HealthChecks"),
            ]
        ),
        .testTarget(
            name: "HealthChecksTests",
            dependencies: [
                .target(name: "HealthChecks"),
                .target(name: "HealthChecksMocks"),
                .product(name: "VaporTesting", package: "vapor")
            ]
        )
    ]
)
