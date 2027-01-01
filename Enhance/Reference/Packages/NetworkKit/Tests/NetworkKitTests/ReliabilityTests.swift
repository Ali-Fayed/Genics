//
//  ReliabilityTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import os
import Testing
@testable import NetworkKit

struct ReliabilityTests {
    private struct Message: Decodable, Equatable { let message: String }
    private struct Event: Decodable { let startsAt: Date }

    @Test func waitsAsLongAsTheServerAsks() async throws {
        let stub = Stub([429, 200], headers: ["Retry-After": "0"])
        _ = try await NetworkClient(transport: stub).send(sampleRequest())
        #expect(await stub.requests.count == 2)
    }

    @Test func givesUpWhenTheServerAsksForTooLong() async throws {
        let stub = Stub([429, 200], headers: ["Retry-After": "120"])
        do {
            _ = try await NetworkClient(transport: stub).send(sampleRequest())
            Issue.record("Expected a rate limit")
        } catch NetworkError.rateLimited(let retryAfter) {
            #expect(retryAfter == 120)
            #expect(await stub.requests.count == 1)
        }
    }

    @Test func readsRetryDates() throws {
        let url = try #require(URL(string: "https://api.example.test"))
        let headers = ["Retry-After": "Wed, 21 Oct 2026 07:28:00 GMT"]
        let response = try #require(HTTPURLResponse(url: url, statusCode: 503, httpVersion: nil, headerFields: headers))
        #expect(RetryPolicy.retryAfter(response, now: Date(timeIntervalSince1970: 1_792_567_670)) == 10)
    }

    @Test func writesRepeatOnlyWithAKey() async throws {
        let client = { (stub: Stub) in NetworkClient(transport: stub, retryPolicy: RetryPolicy(delay: .zero)) }
        let plain = Stub([503, 200])
        await #expect(throws: NetworkError.self) { try await client(plain).send(sampleRequest(.post)) }
        #expect(await plain.requests.count == 1)
        let keyed = Stub([503, 200])
        _ = try await client(keyed).send(sampleRequest(.post).idempotencyKey())
        let keys = await keyed.requests.map { $0.value(forHTTPHeaderField: "Idempotency-Key") }
        #expect(keys.count == 2 && keys[0] != nil && keys[0] == keys[1])
    }

    @Test func oneRequestCanOptOutOfRetries() async throws {
        let stub = Stub([503, 200])
        await #expect(throws: NetworkError.self) { try await NetworkClient(transport: stub).send(sampleRequest().retry(.never)) }
        #expect(await stub.requests.count == 1)
    }

    @Test func readsTheServersMessage() async throws {
        let client = NetworkClient(transport: Stub([422], payload: #"{"message":"Name is taken"}"#))
        do {
            _ = try await client.send(sampleRequest(.post))
            Issue.record("Expected an error")
        } catch let error as NetworkError {
            #expect(error.serverMessage(as: Message.self) == Message(message: "Name is taken"))
            #expect(!error.isOffline)
        }
    }

    @Test func emptyAnswersAndHeaders() async throws {
        let headers = ["ETag": "v1", "Link": "<https://api.example.test/items?page=2>; rel=\"next\", <https://evil.test>; rel=\"prev\""]
        let client = NetworkClient(transport: Stub([204, 200], payload: "", headers: headers))
        #expect(try await client.fetch(sampleRequest(.delete), as: EmptyResponse.self) == EmptyResponse())
        let response = try await client.response(sampleRequest())
        #expect(response.header("etag") == "v1")
        #expect(response.nextPage?.absoluteString == "https://api.example.test/items?page=2")
    }

    @Test func linksToAnotherServerAreIgnored() async throws {
        let client = NetworkClient(transport: Stub([200], headers: ["Link": "<https://evil.test/items>; rel=\"next\""]))
        #expect(try await client.response(sampleRequest()).nextPage == nil)
    }

    @Test(arguments: ["2026-01-02T03:04:05Z", "2026-01-02T03:04:05.000Z"])
    func readsDates(_ text: String) async throws {
        let client = NetworkClient(transport: Stub([200], payload: "{\"starts_at\":\"\(text)\"}"), decoder: JSONDecoder.iso8601(snakeCase: true))
        #expect(try await client.fetch(sampleRequest(), as: Event.self).startsAt == Date(timeIntervalSince1970: 1_767_323_045))
    }

    @Test func identicalReadsAreSentOnce() async throws {
        let stub = Stub([200, 200], delay: .milliseconds(100))
        let client = NetworkClient(transport: MergingTransport(stub))
        async let first = client.send(sampleRequest())
        async let second = client.send(sampleRequest())
        async let other = client.send(sampleRequest().header("Accept", "text/plain"))
        _ = try await (first, second, other)
        #expect(await stub.requests.count == 2)
    }

    @Test func leavingASharedReadKeepsItForOthers() async throws {
        let stub = Stub([200], delay: .milliseconds(200))
        let client = NetworkClient(transport: MergingTransport(stub))
        let leaving = Task { try await client.send(sampleRequest()) }
        let staying = Task { try await client.send(sampleRequest()) }
        try await Task.sleep(for: .milliseconds(60))
        leaving.cancel()
        await #expect(throws: CancellationError.self) { try await leaving.value }
        #expect(try await !staying.value.isEmpty)
    }

    @Test func eventsHoldNothingPrivate() async throws {
        let recorder = Recorder()
        let request = try sampleRequest().query("email", "me@example.test").header("Authorization", "secret")
        _ = try await NetworkClient(transport: Stub([200]), observer: recorder).send(request)
        let event = try #require(recorder.events.withLock { $0.first })
        #expect(event.queryNames == ["email"])
        #expect(!"\(event)".contains("me@example.test") && !"\(event)".contains("secret"))
    }

    @Test func savedAnswersFollowTheRule() throws {
        #expect(try sampleRequest().cache(.reload).build().cachePolicy == .reloadIgnoringLocalCacheData)
        #expect(try sampleRequest().build().cachePolicy == .useProtocolCachePolicy)
    }

    @Test(arguments: ["example.com", "example.com/v1", "example.com:8443/v1"])
    func readsAServerAddress(_ host: String) throws {
        let request = try RequestBuilder(baseURL: ServerAddress.url(host: host)).path("items").build()
        #expect(request.url?.absoluteString == "https://\(host)/items")
    }

    @Test(arguments: [nil, "", "$(API_HOST)", "example.com//path", "example.com/?a=1", "user@example.com", "/path"])
    func refusesABrokenServerAddress(_ host: String?) {
        #expect(throws: NetworkError.self) { try ServerAddress.url(host: host) }
    }
}

private final class Recorder: NetworkObserver {
    let events = OSAllocatedUnfairLock<[NetworkEvent]>(initialState: [])
    func didFinish(_ event: NetworkEvent) { events.withLock { $0.append(event) } }
}
