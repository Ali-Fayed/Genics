//
//  LocalizationTests.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import AppResources
import Testing
@testable import Genics

@Suite("Localization")
struct LocalizationTests {
    @Test("every text exists in every language", arguments: L10n.allCases, AppLanguage.allCases)
    func everyTextIsTranslated(key: L10n, language: AppLanguage) {
        let text = key.text(in: language.locale)
        #expect(!text.isEmpty)
        #expect(text != key.rawValue)
    }
}
