//
//  NetworkInterceptor.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// Middleware can adapt outgoing requests and inspect or reject incoming responses.
public protocol NetworkInterceptor: Sendable {
    /// Changes a request before every try.
    func adapt(_ request: URLRequest) async throws -> URLRequest
    /// Throws to reject an answer.
    func inspect(_ response: HTTPURLResponse, data: Data) async throws
}

public extension NetworkInterceptor {
    /// Changes nothing.
    func adapt(_ request: URLRequest) async throws -> URLRequest { request }
    /// Accepts everything.
    func inspect(_ response: HTTPURLResponse, data: Data) async throws {}
}
