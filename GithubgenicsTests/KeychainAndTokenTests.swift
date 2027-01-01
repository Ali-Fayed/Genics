//
//  KeychainAndTokenTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Alamofire
import Foundation
import Security
import Testing
@testable import Githubgenics

@Suite(.serialized)
struct KeychainAndTokenTests {

    @Test("GenericPasswordQueryable builds generic password query for service")
    func queryableBuildsServiceQuery() {
        let queryable = GenericPasswordQueryable(service: "GitHubService.TestQuery")
        let query = queryable.query
        #expect(query[String(kSecClass)] as? String == String(kSecClassGenericPassword))
        #expect(query[String(kSecAttrService)] as? String == "GitHubService.TestQuery")
    }

    @Test("GitSecureStore sets, reads, updates, and removes values cleanly")
    func secureStoreCRUD() throws {
        let service = "GitHubService.UnitTest.\(UUID().uuidString)"
        let store = GitSecureStore(secureStoreQueryable: GenericPasswordQueryable(service: service))
        defer { try? store.removeAllValues() }

        #expect(try store.getValue(for: "accessToken") == nil)

        try store.setValue("token-v1", for: "accessToken")
        #expect(try store.getValue(for: "accessToken") == "token-v1")

        try store.setValue("token-v2", for: "accessToken")
        #expect(try store.getValue(for: "accessToken") == "token-v2")

        try store.removeValue(for: "accessToken")
        #expect(try store.getValue(for: "accessToken") == nil)
    }

    @Test("RequestIntercptor attaches Authorization header when token is stored and omits when cleared")
    func interceptorAuthorizationHeader() async throws {
        let previousToken = TokenManager.shared.fetchAccessToken()
        defer {
            if let previousToken {
                TokenManager.shared.saveAccessToken(gitToken: AccessToken(accessToken: previousToken, tokenType: "bearer"))
            } else {
                TokenManager.shared.clearAccessToken()
            }
        }

        let interceptor = RequestIntercptor()
        #expect(interceptor.retryLimit == 5)
        #expect(interceptor.retryDelay == 10)

        TokenManager.shared.saveAccessToken(gitToken: AccessToken(accessToken: "unit-test-token", tokenType: "bearer"))
        let baseRequest = try GitRequestRouter.gitAuthenticatedUser.asURLRequest()
        let adaptedWithToken: URLRequest = try await withCheckedThrowingContinuation { continuation in
            interceptor.adapt(baseRequest, for: Session.default) { result in
                continuation.resume(with: result)
            }
        }
        #expect(adaptedWithToken.value(forHTTPHeaderField: "Authorization") == "token unit-test-token")

        TokenManager.shared.clearAccessToken()
        let adaptedWithoutToken: URLRequest = try await withCheckedThrowingContinuation { continuation in
            interceptor.adapt(baseRequest, for: Session.default) { result in
                continuation.resume(with: result)
            }
        }
        #expect(adaptedWithoutToken.value(forHTTPHeaderField: "Authorization") == nil)
    }
}
