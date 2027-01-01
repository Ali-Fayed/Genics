//
//  AppContainer.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import DataLayer
import Presentation
import Foundation

/// Composition root: the only place that knows concrete types. Holds what lives as long as the app.
struct AppContainer {
    /// Shared by every window, so a change to language or appearance reaches all of them.
    let settings: SettingsViewModel
    let itemRepository: any ItemRepository
    let userRepository: any UserRepository

    init(defaults: UserDefaults = .standard, bundle: Bundle = .main) {
        let settingsRepository = UserDefaultsSettingsRepository(defaults: defaults)
        settings = SettingsViewModel(
            loadSettings: LoadSettingsUseCase(repository: settingsRepository, deviceLanguages: bundle.preferredLocalizations),
            saveSettings: SaveSettingsUseCase(repository: settingsRepository),
            version: AppVersion(info: bundle.infoDictionary ?? [:])
        )
        itemRepository = SampleItemRepository()
        userRepository = RemoteUserRepository()
    }
}
