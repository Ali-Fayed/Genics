//
//  NetworkError.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Everything that can go wrong between building a request and reading its answer.
public enum NetworkError: Error, Sendable {
    case invalidRequest
    case invalidURL
    case invalidResponse
    case transport(URLError.Code)
    case rateLimited(retryAfter: TimeInterval?)
    case http(status: Int, body: Data)
    case decoding(DecodingError)
    /// The session ended and couldn't be renewed. Ask the person to sign in again.
    case signedOut

    /// Reads the server's own error message, or returns nil when the body has another shape.
    public func serverMessage<Message: Decodable>(
        as type: Message.Type, decoder: any ResponseDecoder = JSONDecoder()
    ) -> Message? {
        guard case .http(_, let body) = self else { return nil }
        return try? decoder.decode(type, from: body)
    }

    /// Whether the device had no connection, as opposed to a slow or failing server.
    public var isOffline: Bool {
        guard case .transport(let code) = self else { return false }
        return [.notConnectedToInternet, .dataNotAllowed, .internationalRoamingOff].contains(code)
    }
}
