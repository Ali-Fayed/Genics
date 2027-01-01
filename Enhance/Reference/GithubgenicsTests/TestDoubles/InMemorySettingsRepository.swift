//
//  InMemorySettingsRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
import AppResources
@testable import Githubgenics

/// Keeps settings in memory for tests.
nonisolated final class InMemorySettingsRepository: SettingsRepository {
    private(set) var language: AppLanguage?
    private(set) var appearance: AppAppearance?

    init(language: AppLanguage? = nil, appearance: AppAppearance? = nil) {
        self.language = language
        self.appearance = appearance
    }

    func loadLanguage() -> AppLanguage? { language }
    func loadAppearance() -> AppAppearance? { appearance }

    func save(_ settings: AppSettings) {
        language = settings.language
        appearance = settings.appearance
    }
}
