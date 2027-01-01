//
//  AppResourcesTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import Testing

struct AppResourcesTests {

    @Test("Every L10n key resolves to a non-empty translation in English and Arabic")
    func everyKeyResolvesInEnglishAndArabic() {
        for key in L10n.allCases {
            let english = key.text(forLanguageCode: "en")
            let arabic = key.text(forLanguageCode: "ar")
            #expect(!english.isEmpty, "Empty English string for \(key.rawValue)")
            #expect(!arabic.isEmpty, "Empty Arabic string for \(key.rawValue)")
        }
    }

    @Test("Every typed symbol and image name is non-empty")
    func typedAssetsAreNonEmpty() {
        for symbol in AppSymbols.allCases {
            #expect(!symbol.rawValue.isEmpty)
        }
        for image in AppImages.allCases {
            #expect(!image.rawValue.isEmpty)
        }
    }
}
