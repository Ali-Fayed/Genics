//
//  AppVersion.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources

/// The version and build shown in Settings.
public nonisolated struct AppVersion: Equatable, Sendable {
    public let marketing: String
    public let build: String

    /// Reads the values Xcode fills in from the xcconfig files.
    public init(info: [String: Any]) {
        marketing = info[AppKeys.version] as? String ?? AppKeys.missing
        build = info[AppKeys.build] as? String ?? AppKeys.missing
    }

    public var text: String { AppKeys.versionText(marketing, build) }
}
