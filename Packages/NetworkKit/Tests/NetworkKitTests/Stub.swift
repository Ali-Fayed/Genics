//
//  Stub.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import NetworkKit

/// Answers with the given statuses in order.
actor Stub: HTTPTransport {
    private var statuses: [Int]
    private(set) var requests: [URLRequest] = []
    private let payload: String
    private let headers: [String: String]
    private let delay: Duration

    init(
        _ statuses: [Int], payload: String = #"[{"id":42,"login":"sample"}]"#, headers: [String: String] = [:], delay: Duration = .zero
    ) {
        self.statuses = statuses
        self.payload = payload
        self.headers = headers
        self.delay = delay
    }

    func send(_ request: URLRequest) async throws -> (Data, URLResponse) {
        requests.append(request)
        guard !statuses.isEmpty, let url = request.url,
              let response = HTTPURLResponse(url: url, statusCode: statuses.removeFirst(), httpVersion: nil, headerFields: headers)
        else { throw URLError(.badServerResponse) }
        try await Task.sleep(for: delay)
        return (Data(payload.utf8), response)
    }
}

/// A request to a server that doesn't exist.
func sampleRequest(_ method: HTTPMethod = .get, path: String = "items") throws -> RequestBuilder {
    guard let url = URL(string: "https://api.example.test") else { throw NetworkError.invalidURL }
    return RequestBuilder(baseURL: url, method: method).path(path)
}
