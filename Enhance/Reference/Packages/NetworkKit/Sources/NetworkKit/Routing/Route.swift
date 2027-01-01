//
//  Route.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

public enum HTTPMethod: String, Sendable {
    case get = "GET", post = "POST", put = "PUT", patch = "PATCH", delete = "DELETE"
    case head = "HEAD", options = "OPTIONS"
}

/// Routers own endpoint definitions. Each call starts with an independent builder.
public protocol Route: Sendable {
    func request() throws -> RequestBuilder
}

public extension Route {
    /// Build directly when no extra overrides are needed.
    func build() throws -> URLRequest { try request().build() }
}
