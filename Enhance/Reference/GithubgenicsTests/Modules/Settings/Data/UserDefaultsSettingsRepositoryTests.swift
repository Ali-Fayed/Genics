//
//  UserDefaultsSettingsRepositoryTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
@testable import DataLayer
import Foundation
import AppResources
import Testing
@testable import Githubgenics

@Suite("Settings storage")
struct UserDefaultsSettingsRepositoryTests {
    /// Runs a test against empty storage, and removes it afterwards.
    private func withDefaults(_ body: (UserDefaults) throws -> Void) throws {
        let suite = UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        try body(defaults)
    }

    @Test("saved settings are read back")
    func roundTrip() throws {
        try withDefaults { defaults in
            UserDefaultsSettingsRepository(defaults: defaults).save(AppSettings(language: .english, appearance: .light))
            let repository = UserDefaultsSettingsRepository(defaults: defaults)
            #expect(repository.loadLanguage() == .english)
            #expect(repository.loadAppearance() == .light)
        }
    }

    @Test("damaged values are ignored")
    func damagedValues() throws {
        try withDefaults { defaults in
            defaults.set("xx", forKey: AppKeys.language)
            defaults.set(7, forKey: AppKeys.appearance)
            let repository = UserDefaultsSettingsRepository(defaults: defaults)
            #expect(repository.loadLanguage() == nil)
            #expect(repository.loadAppearance() == nil)
        }
    }
}
