//
//  SecurityTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Security
import Testing
@testable import Githubgenics

@Suite(.serialized)
struct SecurityTests {

    @Test("GitSecureStore stores items with kSecAttrAccessibleWhenUnlockedThisDeviceOnly and migrates legacy items")
    func keychainAccessibilityAndMigration() throws {
        let service = "GitHubService.SecurityTest.\(UUID().uuidString)"
        let account = "accessToken"
        let queryable = GenericPasswordQueryable(service: service)
        let store = GitSecureStore(secureStoreQueryable: queryable)
        defer { try? store.removeAllValues() }

        // Seed a legacy item with broader accessibility to simulate an existing install.
        var legacyItem = queryable.query
        legacyItem[String(kSecAttrAccount)] = account
        legacyItem[String(kSecValueData)] = Data("legacy-token".utf8)
        legacyItem[String(kSecAttrAccessible)] = kSecAttrAccessibleAfterFirstUnlock
        let addStatus = SecItemAdd(legacyItem as CFDictionary, nil)
        #expect(addStatus == errSecSuccess)

        // Reading migrates it transparently without losing the token.
        let value = try store.getValue(for: account)
        #expect(value == "legacy-token")

        var inspectQuery = queryable.query
        inspectQuery[String(kSecAttrAccount)] = account
        inspectQuery[String(kSecReturnAttributes)] = kCFBooleanTrue
        var result: AnyObject?
        let inspectStatus = SecItemCopyMatching(inspectQuery as CFDictionary, &result)
        #expect(inspectStatus == errSecSuccess)
        let attributes = try #require(result as? [String: Any])
        #expect(attributes[String(kSecAttrAccessible)] as? String == String(kSecAttrAccessibleWhenUnlockedThisDeviceOnly))
    }

    @Test("RequestIntercptor attaches auth only to api.github.com and retries only idempotent methods")
    func interceptorSecurityPolicies() {
        #expect(RequestIntercptor.shouldAttachAuthorization(to: URL(string: "https://api.github.com/user")))
        #expect(!RequestIntercptor.shouldAttachAuthorization(to: URL(string: "https://github.com/login/oauth/access_token")))
        #expect(!RequestIntercptor.shouldAttachAuthorization(to: URL(string: "http://api.github.com/user")))
        #expect(!RequestIntercptor.shouldAttachAuthorization(to: URL(string: "https://evil.example.com/user")))

        #expect(RequestIntercptor.isIdempotentMethod("GET"))
        #expect(RequestIntercptor.isIdempotentMethod("HEAD"))
        #expect(RequestIntercptor.isIdempotentMethod("OPTIONS"))
        #expect(!RequestIntercptor.isIdempotentMethod("POST"))
        #expect(!RequestIntercptor.isIdempotentMethod("DELETE"))
        #expect(!RequestIntercptor.isIdempotentMethod(nil))
    }

    @Test("GithubViewController allows only HTTPS GitHub hosts and blocks web sign-in pages")
    func webViewURLAllowlist() throws {
        #expect(GithubViewController.isAllowedWebURL(try #require(URL(string: "https://github.com/"))))
        #expect(GithubViewController.isAllowedWebURL(try #require(URL(string: "https://github.com/Ali-Fayed/Githubgenics"))))
        #expect(GithubViewController.isAllowedWebURL(try #require(URL(string: "https://docs.github.com/en"))))
        #expect(!GithubViewController.isAllowedWebURL(try #require(URL(string: "https://github.com/login"))))
        #expect(!GithubViewController.isAllowedWebURL(try #require(URL(string: "https://github.com/login/oauth/authorize"))))
        #expect(!GithubViewController.isAllowedWebURL(try #require(URL(string: "https://github.com/session"))))
        #expect(!GithubViewController.isAllowedWebURL(try #require(URL(string: "http://github.com/"))))
        #expect(!GithubViewController.isAllowedWebURL(try #require(URL(string: "https://example.com/"))))
    }

    @Test("LoginViewController validates OAuth callback scheme, state, and code before accepting")
    func oauthCallbackValidation() throws {
        let validURL = try #require(URL(string: "githubgenicapp://callback?code=abc123&state=expected-state"))
        #expect(LoginViewController.extractOAuthCode(from: validURL, expectedState: "expected-state") == "abc123")

        let wrongStateURL = try #require(URL(string: "githubgenicapp://callback?code=abc123&state=tampered"))
        #expect(LoginViewController.extractOAuthCode(from: wrongStateURL, expectedState: "expected-state") == nil)

        let wrongSchemeURL = try #require(URL(string: "https://github.com/callback?code=abc123&state=expected-state"))
        #expect(LoginViewController.extractOAuthCode(from: wrongSchemeURL, expectedState: "expected-state") == nil)

        let emptyCodeURL = try #require(URL(string: "githubgenicapp://callback?code=&state=expected-state"))
        #expect(LoginViewController.extractOAuthCode(from: emptyCodeURL, expectedState: "expected-state") == nil)
    }

    @Test("App bundle includes PrivacyInfo.xcprivacy declaring no tracking and UserDefaults reason")
    func privacyManifestPresentAndValid() throws {
        let bundle = Bundle(for: AppDelegate.self)
        let manifestURL = try #require(bundle.url(forResource: "PrivacyInfo", withExtension: "xcprivacy"))
        let data = try Data(contentsOf: manifestURL)
        let plist = try #require(PropertyListSerialization.propertyList(from: data, format: nil) as? [String: Any])
        #expect(plist["NSPrivacyTracking"] as? Bool == false)
        let apiTypes = try #require(plist["NSPrivacyAccessedAPITypes"] as? [[String: Any]])
        let categories = apiTypes.compactMap { $0["NSPrivacyAccessedAPIType"] as? String }
        #expect(categories.contains("NSPrivacyAccessedAPICategoryUserDefaults"))
    }
}
