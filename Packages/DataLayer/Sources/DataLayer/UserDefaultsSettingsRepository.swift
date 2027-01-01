//
//  UserDefaultsSettingsRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Foundation

/// Persists app appearance settings in `UserDefaults`, preserving the legacy `"mySwitch"` key.
public final class UserDefaultsSettingsRepository: SettingsRepositoryProtocol, @unchecked Sendable {
    // Safe: `UserDefaults` is thread-safe according to Apple Foundation documentation.
    private let defaults: UserDefaults
    private let darkModeKey: String

    /// Creates a settings repository backed by the given `UserDefaults` store.
    public init(defaults: UserDefaults = .standard, darkModeKey: String = "mySwitch") {
        self.defaults = defaults
        self.darkModeKey = darkModeKey
    }

    public func isDarkModeEnabled() -> Bool {
        defaults.bool(forKey: darkModeKey)
    }

    public func setDarkModeEnabled(_ enabled: Bool) {
        defaults.set(enabled, forKey: darkModeKey)
    }
}
