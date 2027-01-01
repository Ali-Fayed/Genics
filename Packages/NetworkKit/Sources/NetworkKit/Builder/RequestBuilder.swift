//
//  RequestBuilder.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Choices for one request that aren't part of the HTTP message.
struct RequestOptions: Sendable {
    var retryPolicy: RetryPolicy?
    var isAuthenticated = true
}

/// Where an answer may come from.
public enum CacheRule: Sendable {
    /// Follow the server's caching headers.
    case standard
    /// Always ask the server.
    case reload
    /// Use any saved answer, even an old one, and ask the server only when there is none.
    case preferSaved
    /// Never use the network.
    case onlySaved

    var policy: URLRequest.CachePolicy {
        switch self {
        case .standard: .useProtocolCachePolicy
        case .reload: .reloadIgnoringLocalCacheData
        case .preferSaved: .returnCacheDataElseLoad
        case .onlySaved: .returnCacheDataDontLoad
        }
    }
}

/// Builders can be stored, branched and extended without mutating earlier requests.
public struct RequestBuilder: Sendable {
    private let baseURL: URL
    private let method: HTTPMethod
    private var segments: [String] = []
    private var parameters: [URLQueryItem] = []
    private var fields: [String: String] = [:]
    private var payload: Data?
    private var interval: TimeInterval = 30
    private var cacheRule = CacheRule.standard
    private(set) var options = RequestOptions()

    static let idempotencyHeader = "Idempotency-Key"

    /// Starts from the server's address, which must use HTTPS.
    public init(baseURL: URL, method: HTTPMethod = .get) {
        self.baseURL = baseURL
        self.method = method
    }

    /// Adds one part of the path. Slashes inside it are encoded.
    public func path(_ component: String) -> Self {
        var copy = self
        copy.segments.append(component)
        return copy
    }

    /// Nil omits an optional parameter. Repeated names keep their original order.
    public func query<Value: LosslessStringConvertible>(_ key: String, _ value: Value?) -> Self {
        guard let value else { return self }
        return query([URLQueryItem(name: key, value: String(value))])
    }

    /// Repeats the name once for each value.
    public func query<Value: LosslessStringConvertible>(_ key: String, values: [Value]) -> Self {
        query(values.map { URLQueryItem(name: key, value: String($0)) })
    }

    /// Adds ready-made items in order.
    public func query(_ items: [URLQueryItem]) -> Self {
        var copy = self
        copy.parameters.append(contentsOf: items)
        return copy
    }

    /// Drops earlier values of the same name first.
    public func replacingQuery<Value: LosslessStringConvertible>(_ key: String, with value: Value?) -> Self {
        var copy = self
        copy.parameters.removeAll { $0.name == key }
        return copy.query(key, value)
    }

    /// Sets a header. A later value replaces an earlier one, whatever the letter case.
    public func header(_ key: String, _ value: String) -> Self {
        var copy = self
        copy.fields[key.lowercased()] = value
        return copy
    }

    /// Sets several headers.
    public func headers(_ fields: [String: String]) -> Self {
        fields.reduce(self) { $0.header($1.key, $1.value) }
    }

    /// How long to wait for more data before giving up.
    public func timeout(_ seconds: TimeInterval) -> Self {
        var copy = self
        copy.interval = seconds
        return copy
    }

    /// Replaces the client's retry policy for this request.
    public func retry(_ policy: RetryPolicy) -> Self {
        var copy = self
        copy.options.retryPolicy = policy
        return copy
    }

    /// Lets a write be retried, when the server supports the Idempotency-Key header. Keep one key per action.
    public func idempotencyKey(_ key: UUID = UUID()) -> Self {
        header(Self.idempotencyHeader, key.uuidString)
    }

    /// Leaves the token out, for sign-in and refresh requests.
    public func withoutAuthentication() -> Self {
        var copy = self
        copy.options.isAuthenticated = false
        return copy
    }

    /// Chooses between saved answers and the server.
    public func cache(_ rule: CacheRule) -> Self {
        var copy = self
        copy.cacheRule = rule
        return copy
    }

    /// Sends bytes you encoded yourself.
    public func body(_ data: Data, contentType: String) -> Self {
        var copy = header("Content-Type", contentType)
        copy.payload = data
        return copy
    }

    /// Finalize only at the transport boundary so callers can append more options.
    public func build() throws -> URLRequest {
        guard baseURL.scheme == "https", baseURL.host?.isEmpty == false,
              baseURL.fragment == nil, baseURL.query == nil else { throw NetworkError.invalidURL }
        guard interval.isFinite, interval > 0,
              payload == nil || (method != .get && method != .head),
              fields.allSatisfy({ !$0.key.isEmpty && !$0.key.contains(where: \.isNewline) && !$0.value.contains(where: \.isNewline) })
        else { throw NetworkError.invalidRequest }
        var url = baseURL
        for segment in segments {
            guard !segment.isEmpty, segment != ".", segment != ".." else { throw NetworkError.invalidURL }
            url.append(component: segment)
        }
        guard var parts = URLComponents(url: url, resolvingAgainstBaseURL: false) else { throw NetworkError.invalidURL }
        if !parameters.isEmpty { parts.percentEncodedQuery = Self.encode(parameters) }
        guard let endpoint = parts.url else { throw NetworkError.invalidURL }
        var request = URLRequest(url: endpoint, timeoutInterval: interval)
        request.httpMethod = method.rawValue
        request.cachePolicy = cacheRule.policy
        request.allHTTPHeaderFields = fields
        request.httpBody = payload
        return request
    }
}
