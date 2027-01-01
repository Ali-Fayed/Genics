//
//  RequestSigner.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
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

/// Signs requests in. The sign-in tool brings Authenticator, which does this for tokens; conform another type for other schemes.
public protocol RequestSigner: Sendable {
    /// The token for an address, or nil when the address doesn't need one.
    func token(for url: URL?) async throws -> AuthToken?
    /// Replaces a token the server refused.
    func renew(replacing stale: AuthToken) async throws -> AuthToken
}
