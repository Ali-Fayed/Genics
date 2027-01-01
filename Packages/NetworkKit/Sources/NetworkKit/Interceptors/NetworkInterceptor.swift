//
//  NetworkInterceptor.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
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

/// Adds headers that every request needs, unless the request already has them.
public struct HeaderInterceptor: NetworkInterceptor {
    private let headers: [String: String]

    /// Creates it with the shared headers.
    public init(_ headers: [String: String]) {
        self.headers = headers
    }

    /// Adds the missing headers.
    public func adapt(_ request: URLRequest) async throws -> URLRequest {
        var result = request
        for (key, value) in headers where result.value(forHTTPHeaderField: key) == nil {
            result.setValue(value, forHTTPHeaderField: key)
        }
        return result
    }
}
