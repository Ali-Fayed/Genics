//
//  LocalizationTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import Testing
@testable import Githubgenics

@Suite("Localization")
struct LocalizationTests {
    @Test("every text exists in every language", arguments: L10n.allCases, AppLanguage.allCases)
    func everyTextIsTranslated(key: L10n, language: AppLanguage) {
        let text = key.text(in: language.locale)
        #expect(!text.isEmpty)
        #expect(text != key.rawValue)
    }
}
