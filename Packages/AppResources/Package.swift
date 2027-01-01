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
    name: "AppResources",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "AppResources", targets: ["AppResources"])
    ],
    targets: [
        .target(
            name: "AppResources",
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "AppResourcesTests",
            dependencies: ["AppResources"]
        )
    ]
)
