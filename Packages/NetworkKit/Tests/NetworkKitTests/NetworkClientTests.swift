//
//  NetworkClientTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Testing
import NetworkKit

struct NetworkClientTests {
    private func api(_ stub: Stub) -> ListUsersUseCase {
        ListUsersUseCase(client: NetworkClient(transport: stub, interceptors: [APIInterceptor()]))
    }

    @Test func retriesAndDecodesNextPage() async throws {
        let stub = Stub([503, 200])
        let users = try await api(stub).execute(.init(since: 41, limit: 1))
        #expect(users.first?.login == "sample")
        let requests = await stub.requests
        #expect(requests.count == 2)
        let request = try #require(requests.last)
        #expect(request.url?.absoluteString == "https://api.example.test/users?per_page=1&since=41")
        #expect(request.value(forHTTPHeaderField: "Accept") == "application/json")
    }

    @Test func rateLimitsDoNotRetry() async throws {
        let stub = Stub([429])
        do {
            _ = try await api(stub).execute(.init())
            Issue.record("Expected rate limit")
        } catch NetworkError.rateLimited {
            #expect(await stub.requests.count == 1)
        }
    }

    @Test func rejectsMalformedData() async throws {
        do {
            _ = try await api(Stub([200], payload: "{}")).execute(.init())
            Issue.record("Expected decoding failure")
        } catch NetworkError.decoding { return }
    }

    @Test func routerBuildsTheCompleteRequest() throws {
        let request = try APIRouter.users(limit: 500).build()
        #expect(request.url?.query == "per_page=100")
        #expect(request.httpMethod == "GET")
        #expect(request.value(forHTTPHeaderField: "Accept") == "application/json")
    }

    @Test func appendingOptionsLeavesOriginalUnchanged() throws {
        let builder = try ListUsersUseCase().request(.init())
        let extended = builder
            .replacingQuery("per_page", with: 5)
            .query("tag", values: ["a+b & c", "عربي"])
            .query("active", true)
            .query("score", 1.5)
            .headers(["X-Test": "first"])
            .header("x-test", "second")
            .timeout(7)
        let request = try extended.build()
        let url = try #require(request.url)
        let query = try #require(URLComponents(url: url, resolvingAgainstBaseURL: false)?.queryItems)
        #expect(query.map(\.value) == ["5", "a+b & c", "عربي", "true", "1.5"])
        #expect(url.absoluteString.contains("a%2Bb%20%26%20c"))
        #expect(request.timeoutInterval == 7)
        #expect(request.value(forHTTPHeaderField: "X-Test") == "second")
        #expect(try builder.build().url?.query == "per_page=30")
    }

    @Test func configureAtExecution() async throws {
        let stub = Stub([200], payload: #"{"id":42,"login":"sample"}"#)
        let useCase = GetUserUseCase(client: NetworkClient(transport: stub))
        let user = try await useCase.execute("sample") { $0.header("X-Test", "sent").query("extra", 1) }
        #expect(user.id == 42)
        let sent = await stub.requests
        #expect(sent.first?.url?.absoluteString == "https://api.example.test/users/sample?extra=1")
        #expect(sent.first?.value(forHTTPHeaderField: "X-Test") == "sent")
    }

    @Test func pathComponentsAndBodies() throws {
        let url = try #require(URL(string: "https://api.example.test"))
        let post = RequestBuilder(baseURL: url, method: .post).path("one/two")
        let json = try post.json(["count": 2]).build()
        #expect(json.url?.absoluteString == "https://api.example.test/one%2Ftwo")
        #expect(json.httpMethod == "POST")
        #expect(json.value(forHTTPHeaderField: "Content-Type") == "application/json")
        #expect(json.httpBody == Data(#"{"count":2}"#.utf8))
        let form = try post.form([URLQueryItem(name: "name", value: "A+B C")]).build()
        #expect(form.httpBody == Data("name=A%2BB+C".utf8))
        let part = MultipartPart(name: "image", data: Data([0, 255]), fileName: "sample.png", contentType: "image/png")
        let upload = try post.multipart([part]).build()
        #expect(upload.value(forHTTPHeaderField: "Content-Type")?.hasPrefix("multipart/form-data; boundary=") == true)
        #expect(upload.httpBody?.range(of: part.data) != nil)
        #expect(try post.text("sample").build().httpBody == Data("sample".utf8))
        #expect(try post.build().httpBody == nil)
    }

    @Test func invalidRequestsFailBeforeSending() throws {
        let base = try APIRouter.users().request()
        #expect(throws: NetworkError.self) { try base.text("unexpected").build() }
        #expect(throws: NetworkError.self) { try base.path("..").build() }
        #expect(throws: NetworkError.self) { try base.header("X-Test", "a\r\nb").build() }
        #expect(throws: NetworkError.self) { try base.timeout(0).build() }
    }

    @Test func cancellationStopsBeforeSending() async {
        let stub = Stub([200])
        let task = Task {
            withUnsafeCurrentTask { $0?.cancel() }
            return try await api(stub).execute(.init())
        }
        await #expect(throws: CancellationError.self) { try await task.value }
        #expect(await stub.requests.isEmpty)
    }
}
