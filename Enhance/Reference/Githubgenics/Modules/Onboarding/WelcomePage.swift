//
//  WelcomePage.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// The welcome pages, in order. Change their texts in Localizable.xcstrings.
nonisolated enum WelcomePage: Hashable, Sendable {
    case welcome
    case ready

    /// Add your own pages here.
    static let all: [Self] = [.welcome, .ready]
}
