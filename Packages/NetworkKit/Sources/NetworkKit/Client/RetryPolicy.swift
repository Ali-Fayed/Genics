//
//  RetryPolicy.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// When a failed request may be sent again, and how long to wait first.
public struct RetryPolicy: Sendable {
    /// Two more tries for requests that only read.
    public static let standard = RetryPolicy()
    /// Never sends a request twice.
    public static let never = RetryPolicy(retries: 0)

    private let retries: Int
    private let delay: Duration
    private let longestWait: Duration
    private let statuses: Set<Int>

    /// Waits grow with each try and vary a little, so many devices don't return at the same moment.
    /// A server that asks for more than longestWait isn't retried.
    public init(
        retries: Int = 2, delay: Duration = .milliseconds(250), longestWait: Duration = .seconds(30),
        statuses: Set<Int> = [408, 429, 502, 503, 504]
    ) {
        self.retries = min(max(retries, 0), 10)
        self.delay = delay
        self.longestWait = longestWait
        self.statuses = statuses
    }

    /// The wait before sending again after an answer, or nil to give up. Follows Retry-After when there is one.
    func wait(after response: HTTPURLResponse, to request: URLRequest, attempt: Int) -> Duration? {
        guard canRepeat(request, attempt: attempt), statuses.contains(response.statusCode) else { return nil }
        if let asked = Self.retryAfter(response) {
            let duration = Duration.seconds(asked)
            return duration <= longestWait ? duration : nil
        }
        return response.statusCode == 429 ? nil : backoff(attempt)
    }

    /// The wait after losing the connection, or nil to give up.
    func wait(after code: URLError.Code, to request: URLRequest, attempt: Int) -> Duration? {
        let temporary: [URLError.Code] = [.networkConnectionLost, .timedOut, .cannotConnectToHost]
        return canRepeat(request, attempt: attempt) && temporary.contains(code) ? backoff(attempt) : nil
    }

    /// Grows from the first delay, up to the longest wait.
    func backoff(_ attempt: Int) -> Duration {
        min(delay * (1 << min(attempt, 10)), longestWait) * Double.random(in: 0.75...1)
    }

    /// Repeating a write is only safe when the server can recognise it by its key.
    private func canRepeat(_ request: URLRequest, attempt: Int) -> Bool {
        let reads = [HTTPMethod.get.rawValue, HTTPMethod.head.rawValue].contains(request.httpMethod)
        return attempt < retries && (reads || request.value(forHTTPHeaderField: RequestBuilder.idempotencyHeader) != nil)
    }

    /// Reads Retry-After as seconds or as a date.
    static func retryAfter(_ response: HTTPURLResponse, now: Date = Date()) -> TimeInterval? {
        guard let text = response.value(forHTTPHeaderField: "Retry-After") else { return nil }
        if let seconds = TimeInterval(text) { return seconds.isFinite ? min(max(seconds, 0), 86_400) : nil }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.dateFormat = "EEE, dd MMM yyyy HH:mm:ss zzz"
        return formatter.date(from: text).map { min(max($0.timeIntervalSince(now), 0), 86_400) }
    }
}
