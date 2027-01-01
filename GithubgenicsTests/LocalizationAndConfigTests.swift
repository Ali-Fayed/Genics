//
//  LocalizationAndConfigTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import DataLayer
import Foundation
import Testing
@testable import Githubgenics

struct LocalizationAndConfigTests {

    @Test("App bundle preserves bundle identifier, OAuth URL scheme, and photo library permission description")
    func bundleMetadataPreserved() throws {
        let bundle = Bundle(for: AppDelegate.self)
        #expect(bundle.bundleIdentifier == "comm.product.Genics")

        let photoPermission = bundle.object(forInfoDictionaryKey: "NSPhotoLibraryAddUsageDescription") as? String
        #expect(photoPermission?.isEmpty == false)

        let urlTypes = bundle.object(forInfoDictionaryKey: "CFBundleURLTypes") as? [[String: Any]] ?? []
        let schemes = urlTypes.flatMap { $0["CFBundleURLSchemes"] as? [String] ?? [] }
        #expect(schemes.contains("githubgenicapp"))
    }

    @Test("English and Arabic localization tables exist in the app bundle")
    func localizationTablesExist() {
        let bundle = Bundle(for: AppDelegate.self)
        #expect(bundle.path(forResource: "Localizable", ofType: "strings", inDirectory: nil, forLocalization: "en") != nil)
        #expect(bundle.path(forResource: "Localizable", ofType: "strings", inDirectory: nil, forLocalization: "ar") != nil)
        #expect(Titles.homeViewTitle.isEmpty == false)
        #expect(Messages.internetError.isEmpty == false)
    }

    @Test("HomeViewModel populates expected home feature rows and search option rows")
    @MainActor
    func homeViewModelRows() {
        let viewModel = HomeViewModel()
        viewModel.initHomeTableCellData()
        viewModel.initSearchOptionsTableCellData()
        #expect(viewModel.numberOfHomeTableCells == 4)
        #expect(viewModel.numberOfSearchOptionsCells == 3)
        #expect(viewModel.getHomeCellViewModel(at: IndexPath(row: 0, section: 0)).cellHeader == Titles.usersViewTitle)
        #expect(viewModel.getSearchOptionsCellViewModel(at: IndexPath(row: 1, section: 0)).cellHeader == Titles.repositoriesViewTitle)
    }

    @Test("Secure coding round-trips star state dictionary without deprecated unarchiver APIs")
    func starStateSecureCodingRoundTrip() throws {
        let original: [Int: Bool] = [0: true, 3: false, 7: true]
        let archived = try NSKeyedArchiver.archivedData(withRootObject: original, requiringSecureCoding: true)
        let decoded = try NSKeyedUnarchiver.unarchivedObject(
            ofClasses: [NSDictionary.self, NSNumber.self],
            from: archived
        ) as? [Int: Bool]
        #expect(decoded == original)
    }

    @Test("UserDefaultsSettingsRepository persists dark mode preference under legacy mySwitch key")
    func settingsRepositoryPersistsDarkMode() throws {
        let suiteName = "comm.product.Genics.tests.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let repository = UserDefaultsSettingsRepository(defaults: defaults)
        #expect(repository.isDarkModeEnabled() == false)

        repository.setDarkModeEnabled(true)
        #expect(repository.isDarkModeEnabled() == true)
        #expect(defaults.bool(forKey: "mySwitch") == true)

        repository.setDarkModeEnabled(false)
        #expect(repository.isDarkModeEnabled() == false)
    }
}
