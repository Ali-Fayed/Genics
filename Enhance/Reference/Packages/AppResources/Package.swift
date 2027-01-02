//
//  Package.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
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
