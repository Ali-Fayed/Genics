//
//  Package.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "StorageKit",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "StorageKit", targets: ["StorageKit"])
    ],
    targets: [
        .target(name: "StorageKit"),
        .testTarget(name: "StorageKitTests", dependencies: ["StorageKit"])
    ]
)
