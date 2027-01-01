//
//  SettingsViewModel.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import AppResources
import Observation

/// Holds the current settings, and saves every change.
@Observable
public final class SettingsViewModel {
    /// What every window currently uses.
    public private(set) var settings: AppSettings
    public let version: AppVersion
    private let saveSettings: SaveSettingsUseCase

    public init(loadSettings: LoadSettingsUseCase, saveSettings: SaveSettingsUseCase, version: AppVersion) {
        settings = loadSettings.execute()
        self.saveSettings = saveSettings
        self.version = version
    }

    /// Changes the app's language.
    public func didSelectLanguage(_ language: AppLanguage) {
        settings.language = language
        saveSettings.execute(settings)
    }

    /// Changes between system, light and dark.
    public func didSelectAppearance(_ appearance: AppAppearance) {
        settings.appearance = appearance
        saveSettings.execute(settings)
    }
}
