//
//  UserDefaultsSettingsRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Foundation
import AppResources

/// Stores settings in UserDefaults. They aren't sensitive, so they don't need the Keychain.
public nonisolated struct UserDefaultsSettingsRepository: SettingsRepository {
    private let defaults: UserDefaults

    public init(defaults: UserDefaults) {
        self.defaults = defaults
    }

    public func loadLanguage() -> AppLanguage? {
        defaults.string(forKey: AppKeys.language).flatMap(AppLanguage.init(rawValue:))
    }

    public func loadAppearance() -> AppAppearance? {
        defaults.string(forKey: AppKeys.appearance).flatMap(AppAppearance.init(rawValue:))
    }

    public func save(_ settings: AppSettings) {
        defaults.set(settings.language.rawValue, forKey: AppKeys.language)
        defaults.set(settings.appearance.rawValue, forKey: AppKeys.appearance)
    }
}
