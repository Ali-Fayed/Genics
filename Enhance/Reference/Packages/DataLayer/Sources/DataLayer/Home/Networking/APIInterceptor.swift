//
//  APIInterceptor.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import NetworkKit
import Foundation

/// Rate-limit handling stays out of the generic client.
public nonisolated struct APIInterceptor: NetworkInterceptor {
    public init() {}

    public func inspect(_ response: HTTPURLResponse, data: Data) async throws {
        if response.statusCode == 403,
           response.value(forHTTPHeaderField: "X-RateLimit-Remaining") == "0" ||
           response.value(forHTTPHeaderField: "Retry-After") != nil {
            throw NetworkError.rateLimited(retryAfter: nil)
        }
    }
}
