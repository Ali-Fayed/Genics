//
//  AppFoundationTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppFoundation
import Foundation
import Testing

struct AppFoundationTests {

    @Test("Safe subscript returns nil for out-of-bounds indices")
    func safeSubscriptBounds() {
        let items = [10, 20]
        #expect(items[safe: 0] == 10)
        #expect(items[safe: 2] == nil)
        #expect(items[safe: -1] == nil)
    }

    @Test("safeHTTPURL accepts http/https and rejects non-HTTP schemes")
    func safeHTTPURLChecks() {
        #expect(URL.safeHTTPURL(from: "https://github.com")?.host == "github.com")
        #expect(URL.safeHTTPURL(from: "javascript:alert(1)") == nil)
        #expect(URL.safeHTTPURL(from: nil) == nil)
    }
}
