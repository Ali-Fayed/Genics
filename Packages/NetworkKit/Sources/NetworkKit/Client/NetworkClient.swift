//
//  NetworkClient.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Sends requests: prepares them, signs them in, retries what is safe to repeat and decodes the answer.
public struct NetworkClient: Sendable {
    /// Shares identical reads and keeps cached answers in memory.
    public static let defaultTransport: any HTTPTransport = MergingTransport(URLSession.networkKit)

    private let transport: any HTTPTransport
    private let interceptors: [any NetworkInterceptor]
    private let authenticator: (any RequestSigner)?
    private let retryPolicy: RetryPolicy
    private let decoder: any ResponseDecoder
    private let observer: (any NetworkObserver)?

    /// Every part has a sensible default. Share one authenticator between clients of the same account.
    public init(
        transport: any HTTPTransport = NetworkClient.defaultTransport,
        interceptors: [any NetworkInterceptor] = [],
        authenticator: (any RequestSigner)? = nil,
        retryPolicy: RetryPolicy = .standard,
        decoder: any ResponseDecoder = JSONDecoder(),
        observer: (any NetworkObserver)? = nil
    ) {
        self.transport = transport
        self.interceptors = interceptors
        self.authenticator = authenticator
        self.retryPolicy = retryPolicy
        self.decoder = decoder
        self.observer = observer
    }

    /// Decodes the answer outside the caller's actor.
    public func fetch<Value: Decodable & Sendable>(_ builder: RequestBuilder, as type: Value.Type) async throws -> Value {
        let data = try await send(builder)
        if let empty = EmptyResponse() as? Value { return empty }
        return try decode(type, from: data)
    }

    /// Raw bytes, for images and other answers that aren't decoded.
    public func send(_ builder: RequestBuilder) async throws -> Data {
        try await response(builder).data
    }

    /// The answer with its status and headers.
    public func response(_ builder: RequestBuilder) async throws -> NetworkResponse {
        try await perform(builder.build(), options: builder.options)
    }

    /// The finished request, signed in, for work this client doesn't send itself such as file transfers.
    public func prepare(_ builder: RequestBuilder) async throws -> URLRequest {
        try await authorized(builder.build(), options: builder.options).request
    }

    func decode<Value: Decodable>(_ type: Value.Type, from data: Data) throws -> Value {
        do {
            return try decoder.decode(type, from: data)
        } catch let error as DecodingError {
            throw NetworkError.decoding(error)
        }
    }

    func perform(_ original: URLRequest, options: RequestOptions) async throws -> NetworkResponse {
        let policy = options.retryPolicy ?? retryPolicy
        var attempt = 0
        var hasRenewed = false
        while true {
            try Task.checkCancellation()
            let (request, token) = try await authorized(original, options: options)
            let wait: Duration
            do {
                let response = try await exchange(request, attempt: attempt)
                if response.status == 401, !hasRenewed, let token {
                    hasRenewed = true
                    try await renew(token)
                    continue
                }
                for interceptor in interceptors.reversed() {
                    try await interceptor.inspect(response.http, data: response.data)
                }
                try Task.checkCancellation()
                if (200..<300).contains(response.status) { return response }
                guard let pause = policy.wait(after: response.http, to: request, attempt: attempt) else {
                    throw Self.failure(response)
                }
                wait = pause
            } catch let error as URLError {
                guard error.code != .cancelled, !Task.isCancelled else { throw CancellationError() }
                guard let pause = policy.wait(after: error.code, to: request, attempt: attempt) else {
                    throw NetworkError.transport(error.code)
                }
                wait = pause
            }
            try await Task.sleep(for: wait)
            attempt += 1
        }
    }

    /// Runs the interceptors, then adds the current token when the request goes to the account's own server.
    func authorized(_ original: URLRequest, options: RequestOptions) async throws -> (request: URLRequest, token: AuthToken?) {
        var request = original
        for interceptor in interceptors { request = try await interceptor.adapt(request) }
        guard options.isAuthenticated, let token = try await authenticator?.token(for: request.url) else { return (request, nil) }
        request.setValue("Bearer \(token.accessToken)", forHTTPHeaderField: "Authorization")
        return (request, token)
    }

    /// Replaces a token the server refused.
    func renew(_ token: AuthToken) async throws {
        _ = try await authenticator?.renew(replacing: token)
    }

    static func failure(_ response: NetworkResponse) -> NetworkError {
        response.status == 429
            ? .rateLimited(retryAfter: RetryPolicy.retryAfter(response.http))
            : .http(status: response.status, body: response.data)
    }

    /// Sends once and reports how it went.
    private func exchange(_ request: URLRequest, attempt: Int) async throws -> NetworkResponse {
        let start = ContinuousClock.now
        do {
            let (data, response) = try await transport.send(request)
            try Task.checkCancellation()
            guard let http = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
            report(request, attempt: attempt, start: start, outcome: .status(http.statusCode, bytes: data.count))
            return NetworkResponse(data: data, http: http)
        } catch let error as URLError {
            report(request, attempt: attempt, start: start, outcome: .failed(error.code))
            throw error
        }
    }

    private func report(_ request: URLRequest, attempt: Int, start: ContinuousClock.Instant, outcome: NetworkEvent.Outcome) {
        observer?.didFinish(NetworkEvent(request, attempt: attempt + 1, duration: ContinuousClock.now - start, outcome: outcome))
    }
}
