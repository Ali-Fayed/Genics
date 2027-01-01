//
//  RequestSigner.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// Signs requests in. The sign-in tool brings Authenticator, which does this for tokens; conform another type for other schemes.
public protocol RequestSigner: Sendable {
    /// The token for an address, or nil when the address doesn't need one.
    func token(for url: URL?) async throws -> AuthToken?
    /// Replaces a token the server refused.
    func renew(replacing stale: AuthToken) async throws -> AuthToken
}
