//
//  HeaderInterceptor.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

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
