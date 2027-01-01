//
//  LoadSettingsUseCaseTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
import AppResources
import Testing
@testable import Githubgenics

@Suite("Loading settings")
struct LoadSettingsUseCaseTests {
    @Test("saved choices win over the device")
    func savedChoicesWin() {
        let repository = InMemorySettingsRepository(language: .english, appearance: .dark)
        let deviceLanguages = AppLanguage.allCases.reversed().map(\.rawValue)
        let useCase = LoadSettingsUseCase(repository: repository, deviceLanguages: deviceLanguages)
        #expect(useCase.execute() == AppSettings(language: .english, appearance: .dark))
    }

    @Test("without saved choices, the first supported device language is used", arguments: AppLanguage.allCases)
    func followsDevice(language: AppLanguage) {
        let useCase = LoadSettingsUseCase(repository: InMemorySettingsRepository(), deviceLanguages: ["xx", language.rawValue])
        #expect(useCase.execute() == AppSettings(language: language, appearance: .system))
    }

    @Test("an unsupported device language uses the fallback")
    func usesFallback() {
        let useCase = LoadSettingsUseCase(repository: InMemorySettingsRepository(), deviceLanguages: ["xx"])
        #expect(useCase.execute().language == .fallback)
    }
}
