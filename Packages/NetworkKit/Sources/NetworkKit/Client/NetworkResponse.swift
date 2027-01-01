//
//  NetworkResponse.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// A successful answer with its status and headers.
public struct NetworkResponse: Sendable {
    /// The body, which is empty for answers such as 204.
    public let data: Data
    let http: HTTPURLResponse

    /// The HTTP status code.
    public var status: Int { http.statusCode }

    /// Reads a header. Names ignore upper and lower case.
    public func header(_ name: String) -> String? {
        http.value(forHTTPHeaderField: name)
    }

    /// The next page from a standard Link header, when it stays on the same secure server.
    public var nextPage: URL? {
        for link in header("Link")?.components(separatedBy: ",") ?? [] {
            let parts = link.components(separatedBy: ";").map { $0.trimmingCharacters(in: .whitespaces) }
            guard let address = parts.first, address.hasPrefix("<"), address.hasSuffix(">"),
                  parts.dropFirst().contains(where: { $0 == "rel=\"next\"" || $0 == "rel=next" }),
                  let url = URL(string: String(address.dropFirst().dropLast()), relativeTo: http.url)?.absoluteURL,
                  url.scheme == "https", url.host == http.url?.host else { continue }
            return url
        }
        return nil
    }
}

/// Use as a use case's Output when the server answers with nothing worth reading.
public struct EmptyResponse: Decodable, Sendable, Equatable {
    /// Creates the empty answer.
    public init() {}
}
