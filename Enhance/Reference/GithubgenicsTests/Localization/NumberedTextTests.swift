//
//  NumberedTextTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import Testing
@testable import Githubgenics

@Suite("Text with a number")
struct NumberedTextTests {
    @Test("the number replaces its placeholder in every language", arguments: AppLanguage.allCases)
    func fillsNumber(language: AppLanguage) {
        let text = NumberedText(key: .homeExample, number: 2).text(in: language.locale)
        #expect(!text.contains("%"))
        #expect(text != L10n.homeExample.text(in: language.locale))
    }
}
