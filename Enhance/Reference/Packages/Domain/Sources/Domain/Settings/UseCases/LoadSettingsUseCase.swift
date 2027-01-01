//
//  LoadSettingsUseCase.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources

/// Returns saved settings, following the device for anything the user hasn't chosen.
public nonisolated struct LoadSettingsUseCase {
    public let repository: any SettingsRepository
    /// Languages the device prefers, best match first.
    public let deviceLanguages: [String]

    public init(repository: any SettingsRepository, deviceLanguages: [String]) {
        self.repository = repository
        self.deviceLanguages = deviceLanguages
    }

    /// Loads the settings to start with.
    public func execute() -> AppSettings {
        let deviceLanguage = deviceLanguages.lazy.compactMap(AppLanguage.init(rawValue:)).first
        return AppSettings(
            language: repository.loadLanguage() ?? deviceLanguage ?? .fallback,
            appearance: repository.loadAppearance() ?? .system
        )
    }
}
