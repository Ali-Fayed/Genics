//
//  AuthToken.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// What the server gave at sign-in.
public struct AuthToken: Codable, Sendable, Equatable {
    /// Sent with every request to the account's server.
    public var accessToken: String
    /// Exchanged for a new access token.
    public var refreshToken: String?
    /// When known, the token is renewed shortly before.
    public var expiresAt: Date?

    /// Creates a token from a sign-in or refresh answer.
    public init(accessToken: String, refreshToken: String? = nil, expiresAt: Date? = nil) {
        self.accessToken = accessToken
        self.refreshToken = refreshToken
        self.expiresAt = expiresAt
    }
}
