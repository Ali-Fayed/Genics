//
//  Package.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

// swift-tools-version: 6.2
import PackageDescription

/// The same rules for threads as in the app.
let appLike: [SwiftSetting] = [
    .defaultIsolation(MainActor.self),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableUpcomingFeature("InferIsolatedConformances")
]

let package = Package(
    name: "DataLayer",
    platforms: [.iOS("17.0.0")],
    products: [
        .library(name: "DataLayer", targets: ["DataLayer"])
    ],
    dependencies: [
        .package(path: "../Domain"),
        .package(path: "../AppResources"),
        .package(path: "../NetworkKit")
    ],
    targets: [
        .target(name: "DataLayer", dependencies: ["Domain", "AppResources", "NetworkKit"], swiftSettings: appLike)
    ]
)
