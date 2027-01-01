//
//  RequestUseCase.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// Every endpoint has a typed input, a response and an independently testable builder.
public protocol RequestUseCase: Sendable {
    associatedtype Input: Sendable
    associatedtype Output: Decodable & Sendable

    var client: NetworkClient { get }
    associatedtype Endpoint: Route
    func route(_ input: Input) -> Endpoint
}

public extension RequestUseCase {
    func request(_ input: Input) throws -> RequestBuilder {
        try route(input).request()
    }

    func execute(
        _ input: Input,
        configure: @Sendable (RequestBuilder) throws -> RequestBuilder = { $0 }
    ) async throws -> Output {
        let builder = try configure(request(input))
        return try await client.fetch(builder, as: Output.self)
    }
}
