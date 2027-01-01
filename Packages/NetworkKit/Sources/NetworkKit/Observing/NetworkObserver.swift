//
//  NetworkObserver.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Hears about every try, for logs and speed measurements.
public protocol NetworkObserver: Sendable {
    /// Called after each try, including the ones that are repeated.
    func didFinish(_ event: NetworkEvent)
}

/// What happened, without anything private: no headers, bodies or query values.
public struct NetworkEvent: Sendable {
    /// How one try ended.
    public enum Outcome: Sendable, Equatable {
        case status(Int, bytes: Int)
        case failed(URLError.Code)
    }

    /// The HTTP method.
    public let method: String
    /// The server's name.
    public let host: String
    /// The path can hold a name or number, so treat it as private when you store it.
    public let path: String
    /// Names only.
    public let queryNames: [String]
    /// Starts at 1.
    public let attempt: Int
    /// From sending to the last byte.
    public let duration: Duration
    /// How it ended.
    public let outcome: Outcome

    init(_ request: URLRequest, attempt: Int, duration: Duration, outcome: Outcome) {
        let parts = request.url.flatMap { URLComponents(url: $0, resolvingAgainstBaseURL: false) }
        method = request.httpMethod ?? HTTPMethod.get.rawValue
        host = parts?.host ?? ""
        path = parts?.path ?? ""
        queryNames = parts?.queryItems?.map(\.name) ?? []
        self.attempt = attempt
        self.duration = duration
        self.outcome = outcome
    }
}
