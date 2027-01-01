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
    name: "Presentation",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "Presentation", targets: ["Presentation"])
    ],
    dependencies: [
        .package(path: "../Domain"),
        .package(path: "../CoordinatorKit")
    ],
    targets: [
        .target(name: "Presentation", dependencies: ["Domain", "CoordinatorKit"]),
        .testTarget(name: "PresentationTests", dependencies: ["Presentation", "Domain", "CoordinatorKit"])
    ]
)
