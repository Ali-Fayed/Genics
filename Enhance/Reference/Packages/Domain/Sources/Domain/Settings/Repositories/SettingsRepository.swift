//
//  SettingsRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources

/// Keeps settings between launches. Values are nil until the user chooses them.
public nonisolated protocol SettingsRepository {
    /// The saved language, if there is one.
    func loadLanguage() -> AppLanguage?
    /// The saved appearance, if there is one.
    func loadAppearance() -> AppAppearance?
    /// Replaces the saved settings.
    func save(_ settings: AppSettings)
}
