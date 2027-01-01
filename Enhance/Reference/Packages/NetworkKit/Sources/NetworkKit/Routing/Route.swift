//
//  Route.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// Routers own endpoint definitions. Each call starts with an independent builder.
public protocol Route: Sendable {
    func request() throws -> RequestBuilder
}

public extension Route {
    /// Build directly when no extra overrides are needed.
    func build() throws -> URLRequest { try request().build() }
}
