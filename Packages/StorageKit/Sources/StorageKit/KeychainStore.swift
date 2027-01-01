//
//  KeychainStore.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Security

/// Errors thrown by `KeychainStore`.
public enum KeychainStoreError: Error, Equatable, Sendable {
    case stringEncodingFailed
    case stringDecodingFailed
    case unhandledStatus(OSStatus)
}

/// Thread-safe Keychain wrapper enforcing `kSecAttrAccessibleWhenUnlockedThisDeviceOnly`.
public struct KeychainStore: Sendable {
    public let service: String
    public let accessGroup: String?

    /// Creates a Keychain store scoped to `service`.
    public init(service: String, accessGroup: String? = nil) {
        self.service = service
        self.accessGroup = accessGroup
    }

    /// Builds the base Keychain query dictionary for an optional account.
    public func baseQuery(account: String? = nil) -> [String: Any] {
        var query: [String: Any] = [
            String(kSecClass): kSecClassGenericPassword,
            String(kSecAttrService): service
        ]
        #if !targetEnvironment(simulator)
        if let accessGroup {
            query[String(kSecAttrAccessGroup)] = accessGroup
        }
        #endif
        if let account {
            query[String(kSecAttrAccount)] = account
        }
        return query
    }

    /// Saves or updates a UTF-8 string value in the Keychain.
    public func set(_ value: String, for account: String) throws {
        let data = Data(value.utf8)
        var query = baseQuery(account: account)
        var status = SecItemCopyMatching(query as CFDictionary, nil)
        switch status {
        case errSecSuccess:
            let attributes: [String: Any] = [
                String(kSecValueData): data,
                String(kSecAttrAccessible): kSecAttrAccessibleWhenUnlockedThisDeviceOnly
            ]
            status = SecItemUpdate(query as CFDictionary, attributes as CFDictionary)
            guard status == errSecSuccess else { throw KeychainStoreError.unhandledStatus(status) }
        case errSecItemNotFound:
            query[String(kSecValueData)] = data
            query[String(kSecAttrAccessible)] = kSecAttrAccessibleWhenUnlockedThisDeviceOnly
            status = SecItemAdd(query as CFDictionary, nil)
            guard status == errSecSuccess else { throw KeychainStoreError.unhandledStatus(status) }
        default:
            throw KeychainStoreError.unhandledStatus(status)
        }
    }

    /// Reads a UTF-8 string value from the Keychain, migrating older accessibility attributes transparently.
    public func get(for account: String) throws -> String? {
        var query = baseQuery(account: account)
        query[String(kSecMatchLimit)] = kSecMatchLimitOne
        query[String(kSecReturnAttributes)] = kCFBooleanTrue
        query[String(kSecReturnData)] = kCFBooleanTrue

        var result: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &result)
        switch status {
        case errSecSuccess:
            guard
                let item = result as? [String: Any],
                let data = item[String(kSecValueData)] as? Data,
                let value = String(data: data, encoding: .utf8)
            else {
                throw KeychainStoreError.stringDecodingFailed
            }
            if (item[String(kSecAttrAccessible)] as? String) != String(kSecAttrAccessibleWhenUnlockedThisDeviceOnly) {
                try? remove(for: account)
                try? set(value, for: account)
            }
            return value
        case errSecItemNotFound:
            return nil
        default:
            throw KeychainStoreError.unhandledStatus(status)
        }
    }

    /// Deletes a single Keychain item for `account`.
    public func remove(for account: String) throws {
        let status = SecItemDelete(baseQuery(account: account) as CFDictionary)
        guard status == errSecSuccess || status == errSecItemNotFound else {
            throw KeychainStoreError.unhandledStatus(status)
        }
    }
}
