//
//  HTTPTransport.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Inject a deterministic transport for tests or a configured URLSession for production.
public protocol HTTPTransport: Sendable {
    /// Sends one request once. Retries and sign-in belong to NetworkClient.
    func send(_ request: URLRequest) async throws -> (Data, URLResponse)
}

extension URLSession: HTTPTransport {
    /// Sends the request with this session.
    public func send(_ request: URLRequest) async throws -> (Data, URLResponse) {
        try await data(for: request)
    }
}

public extension URLSession {
    /// Keeps cached answers in memory only, so private data never reaches the disk.
    static let networkKit = URLSession(configuration: .networkKit())
}

public extension URLSessionConfiguration {
    /// Servers control caching with their own headers. Raise the disk size only for data that isn't private.
    static func networkKit(memoryBytes: Int = 20_000_000, diskBytes: Int = 0) -> URLSessionConfiguration {
        let configuration = URLSessionConfiguration.default
        configuration.urlCache = URLCache(memoryCapacity: memoryBytes, diskCapacity: diskBytes)
        return configuration
    }
}
