//
//  SafetyTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Testing
import UIKit
@testable import Githubgenics

struct SafetyTests {

    @Test("safeHTTPURL accepts valid http and https URLs and rejects invalid or non-HTTP schemes")
    func safeHTTPURLValidation() {
        #expect(URL.safeHTTPURL(from: "https://github.com/octocat")?.absoluteString == "https://github.com/octocat")
        #expect(URL.safeHTTPURL(from: "http://example.com")?.absoluteString == "http://example.com")
        #expect(URL.safeHTTPURL(from: "  https://github.com  ")?.absoluteString == "https://github.com")
        #expect(URL.safeHTTPURL(from: nil) == nil)
        #expect(URL.safeHTTPURL(from: "") == nil)
        #expect(URL.safeHTTPURL(from: "   ") == nil)
        #expect(URL.safeHTTPURL(from: "javascript:alert(1)") == nil)
        #expect(URL.safeHTTPURL(from: "file:///etc/passwd") == nil)
    }

    @Test("Safe collection subscript returns nil for out-of-bounds indices without crashing")
    func safeCollectionSubscript() {
        let items = ["a", "b", "c"]
        #expect(items[safe: 0] == "a")
        #expect(items[safe: 2] == "c")
        #expect(items[safe: -1] == nil)
        #expect(items[safe: 3] == nil)
        #expect([String]()[safe: 0] == nil)
    }

    @Test("Orgs decodes cleanly when description is null or omitted")
    func orgsDecodesNullDescription() throws {
        let json = Data("""
        [
          {"login": "null-desc-org", "description": null},
          {"login": "missing-desc-org"}
        ]
        """.utf8)
        let orgs = try JSONDecoder().decode([Orgs].self, from: json)
        #expect(orgs.count == 2)
        #expect(orgs[0].orgName == "null-desc-org")
        #expect(orgs[0].orgDescription == nil)
        #expect(orgs[1].orgName == "missing-desc-org")
        #expect(orgs[1].orgDescription == nil)
    }

    @Test("Commit decodes cleanly when top-level GitHub author object is null")
    func commitDecodesNullAuthor() throws {
        let json = Data("""
        [
          {
            "html_url": "https://github.com/octocat/Hello-World/commit/deadbeef",
            "commit": {
              "message": "Unlinked author commit",
              "author": {
                "name": "External Contributor"
              }
            },
            "author": null
          }
        ]
        """.utf8)
        let commits = try JSONDecoder().decode([Commit].self, from: json)
        #expect(commits.count == 1)
        #expect(commits[0].authorName == "External Contributor")
        #expect(commits[0].authorAvatarURL.isEmpty)
        #expect(commits[0].commitURL == "https://github.com/octocat/Hello-World/commit/deadbeef")
    }

    @Test("ApiError decodes partial payloads using decodeIfPresent")
    func apiErrorPartialDecoding() throws {
        let json = Data(#"{"message":"Not Found","statusCode":404}"#.utf8)
        let error = try JSONDecoder().decode(ApiError.self, from: json)
        #expect(error.message == "Not Found")
        #expect(error.statusCode == 404)
        #expect(error.code == nil)
        #expect(error.details == nil)
    }

    @Test("UITableView dequeue returns fallback cell instead of crashing when unregistered")
    @MainActor
    func tableViewDequeueDoesNotCrashWhenUnregistered() {
        let tableView = UITableView()
        let cell: UITableViewCell = tableView.dequeue()
        #expect(cell.reuseIdentifier == "UITableViewCell")
    }

    @Test("GithubViewController bar button actions execute safely without crashing")
    @MainActor
    func githubWebViewBarButtonsAreSafe() {
        let controller = GithubViewController()
        controller.loadViewIfNeeded()
        controller.goBackTapped()
        controller.goForwardTapped()
        #expect(controller.navigationItem.rightBarButtonItems?.count == 2)
    }
}
