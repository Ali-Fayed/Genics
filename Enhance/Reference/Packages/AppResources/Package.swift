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
    platforms: [.iOS("17.0.0")],
    products: [
        .library(name: "AppResources", targets: ["AppResources"])
    ],
    targets: [
        .target(name: "AppResources", resources: [.process("Resources")])
    ]
)
