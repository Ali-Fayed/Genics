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
    name: "DataLayer",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "DataLayer", targets: ["DataLayer"])
    ],
    dependencies: [
        .package(path: "../Domain")
    ],
    targets: [
        .target(name: "DataLayer", dependencies: ["Domain"]),
        .testTarget(name: "DataLayerTests", dependencies: ["DataLayer", "Domain"])
    ]
)
