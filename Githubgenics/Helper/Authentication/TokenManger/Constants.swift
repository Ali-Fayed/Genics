//
//  Constants.swift
//  Githubgenics
//
//  Created by Ali Fayed on 30/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import Foundation

/// GitHub OAuth configuration loaded from a git-ignored `Secrets.plist` or environment variables.
enum Constants {
    private static var secrets: [String: Any] {
        guard
            let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
            let data = try? Data(contentsOf: url),
            let dictionary = try? PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any]
        else {
            return [:]
        }
        return dictionary
    }

    static var clientID: String {
        if let value = secrets["GITHUB_CLIENT_ID"] as? String, !value.isEmpty {
            return value
        }
        return ProcessInfo.processInfo.environment["GITHUB_CLIENT_ID"] ?? ""
    }

    static var clientSecret: String {
        if let value = secrets["GITHUB_CLIENT_SECRET"] as? String, !value.isEmpty {
            return value
        }
        return ProcessInfo.processInfo.environment["GITHUB_CLIENT_SECRET"] ?? ""
    }

    static var isOAuthConfigured: Bool {
        !clientID.isEmpty && !clientSecret.isEmpty
    }

    static let redirectURI = "githubgenicapp"
    static let scope = "repo user"
    static let authorizeURL = "https://github.com/login/oauth/authorize"
}
