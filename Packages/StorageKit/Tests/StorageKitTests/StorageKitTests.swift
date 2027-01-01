//
//  StorageKitTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Security
import StorageKit
import Testing

struct StorageKitTests {

    @Test("KeychainStore builds generic password query with service and account")
    func keychainBaseQuery() {
        let store = KeychainStore(service: "GitHubService")
        let query = store.baseQuery(account: "accessToken")
        #expect(query[String(kSecClass)] as? String == String(kSecClassGenericPassword))
        #expect(query[String(kSecAttrService)] as? String == "GitHubService")
        #expect(query[String(kSecAttrAccount)] as? String == "accessToken")
    }
}
