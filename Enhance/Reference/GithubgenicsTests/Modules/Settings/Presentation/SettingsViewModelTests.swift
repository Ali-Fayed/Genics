//
//  SettingsViewModelTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
@testable import Presentation
import AppResources
import Testing
@testable import Githubgenics

@Suite("Settings")
struct SettingsViewModelTests {
    @Test("choosing a language applies and saves it", arguments: AppLanguage.allCases)
    func selectsLanguage(language: AppLanguage) {
        let repository = InMemorySettingsRepository()
        let viewModel = makeViewModel(repository)
        viewModel.didSelectLanguage(language)
        #expect(viewModel.settings.language == language)
        #expect(repository.language == language)
    }

    @Test("choosing an appearance applies and saves it", arguments: AppAppearance.allCases)
    func selectsAppearance(appearance: AppAppearance) {
        let repository = InMemorySettingsRepository()
        let viewModel = makeViewModel(repository)
        viewModel.didSelectAppearance(appearance)
        #expect(viewModel.settings.appearance == appearance)
        #expect(repository.appearance == appearance)
    }

    @Test("the version shows a dash when the values are missing")
    func missingVersion() {
        #expect(AppVersion(info: [:]).text == "– (–)")
        #expect(AppVersion(info: ["CFBundleShortVersionString": "1.2", "CFBundleVersion": "3"]).text == "1.2 (3)")
    }

    private func makeViewModel(_ repository: InMemorySettingsRepository) -> SettingsViewModel {
        SettingsViewModel(
            loadSettings: LoadSettingsUseCase(repository: repository, deviceLanguages: []),
            saveSettings: SaveSettingsUseCase(repository: repository),
            version: AppVersion(info: [:])
        )
    }
}
