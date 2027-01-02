//
//  WelcomePage.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

/// The welcome pages, in order. Change their texts in Localizable.xcstrings.
nonisolated enum WelcomePage: Hashable, Sendable {
    case welcome
    case ready

    /// Add your own pages here.
    static let all: [Self] = [.welcome, .ready]
}
