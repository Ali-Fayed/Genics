//
//  AppAppearance.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

/// How the app picks between light and dark.
public nonisolated enum AppAppearance: String, CaseIterable, Sendable {
    case system
    case light
    case dark
}
