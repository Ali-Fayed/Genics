//
//  AsyncNetworkingAndCoordinatorTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import CoordinatorKit
import Foundation
import NetworkKit
import Testing
@testable import Githubgenics

private struct MockResponsePayload: Codable, Equatable, Sendable {
    let login: String
}

private struct MockURLRequest: URLRequestProviding {
    let url: URL

    func asURLRequest() throws -> URLRequest {
        URLRequest(url: url)
    }
}

private final class StubURLProtocol: URLProtocol {
    nonisolated(unsafe) static var handler: ((URLRequest) throws -> (HTTPURLResponse, Data))?

    override static func canInit(with request: URLRequest) -> Bool { true }
    override static func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        guard let handler = Self.handler else {
            client?.urlProtocol(self, didFailWithError: URLError(.badServerResponse))
            return
        }
        do {
            let (response, data) = try handler(request)
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: data)
            client?.urlProtocolDidFinishLoading(self)
        } catch {
            client?.urlProtocol(self, didFailWithError: error)
        }
    }

    override func stopLoading() {}
}

@Suite(.serialized)
struct AsyncNetworkingAndCoordinatorTests {

    private func makeStubSession() -> URLSession {
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [StubURLProtocol.self]
        return URLSession(configuration: config)
    }

    @Test("Async NetworkingManger decodes valid JSON responses")
    func asyncNetworkingDecodesValidPayload() async throws {
        let expected = MockResponsePayload(login: "octocat")
        let data = try JSONEncoder().encode(expected)
        let url = try #require(URL(string: "https://api.github.com/users/octocat"))
        let response = try #require(HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil))
        StubURLProtocol.handler = { _ in
            return (response, data)
        }

        let manager = NetworkingManger(session: makeStubSession())
        let decoded = try await manager.performRequest(
            dataModel: MockResponsePayload.self,
            requestData: MockURLRequest(url: url)
        )
        #expect(decoded == expected)
    }

    @Test("Async NetworkingManger throws NetworkError.http on 404 responses")
    func asyncNetworkingThrowsOnHTTPFailure() async throws {
        let url = try #require(URL(string: "https://api.github.com/users/missing"))
        let response = try #require(HTTPURLResponse(url: url, statusCode: 404, httpVersion: nil, headerFields: nil))
        StubURLProtocol.handler = { _ in
            return (response, Data("{\"message\":\"Not Found\"}".utf8))
        }

        let manager = NetworkingManger(session: makeStubSession())
        do {
            _ = try await manager.performRequest(
                dataModel: MockResponsePayload.self,
                requestData: MockURLRequest(url: url)
            )
            Issue.record("Expected HTTP 404 error")
        } catch let NetworkError.http(status, _) {
            #expect(status == 404)
        }
    }

    @Test("Async NetworkingManger throws DecodingError on malformed JSON")
    func asyncNetworkingThrowsOnMalformedJSON() async throws {
        let url = try #require(URL(string: "https://api.github.com/users/badjson"))
        let response = try #require(HTTPURLResponse(url: url, statusCode: 200, httpVersion: nil, headerFields: nil))
        StubURLProtocol.handler = { _ in
            return (response, Data("not-json".utf8))
        }

        let manager = NetworkingManger(session: makeStubSession())
        await #expect(throws: DecodingError.self) {
            _ = try await manager.performRequest(
                dataModel: MockResponsePayload.self,
                requestData: MockURLRequest(url: url)
            )
        }
    }

    @Test("NavigationArchive round-trips routes and ignores corrupted data")
    func navigationArchiveRoundTripAndCorruptData() {
        let encoded = NavigationArchive.encode(["home", "detail"])
        #expect(encoded != nil)
        let decoded = NavigationArchive.decode([String].self, from: encoded)
        #expect(decoded == ["home", "detail"])
        let corrupt = NavigationArchive.decode([String].self, from: Data("bad".utf8))
        #expect(corrupt == nil)
    }
}
