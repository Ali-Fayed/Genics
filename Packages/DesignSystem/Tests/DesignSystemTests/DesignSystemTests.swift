//
//  DesignSystemTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Testing
@testable import DesignSystem

struct DesignSystemTests {

    @Test("Every colour token is named after its job and has light and dark values")
    func everyColourTokenHasPalette() {
        for token in AppColors.Token.allCases {
            #expect(token.rawValue.first?.isLowercase == true)
            #expect(token.palette.light.alpha >= 0 && token.palette.light.alpha <= 1)
            #expect(token.palette.dark.alpha >= 0 && token.palette.dark.alpha <= 1)
        }
    }

    @Test("Equal legacy colours collapse into one semantic token")
    func noTwoTokensShareTheSamePalette() {
        var seen: [AppColors.Palette: AppColors.Token] = [:]
        for token in AppColors.Token.allCases {
            if let existing = seen[token.palette] {
                Issue.record("\(token.rawValue) is equal to \(existing.rawValue)")
            }
            seen[token.palette] = token
        }
    }

    @Test("Spacing and height tokens keep their expected values")
    func dimensionTokensAreStable() {
        #expect(AppDimensions.spacingSmall == 8)
        #expect(AppDimensions.spacingMedium == 15)
        #expect(AppDimensions.spacingLarge == 24)
        #expect(AppDimensions.sectionHeaderHeight == 40)
        #expect(AppDimensions.conditionLabelHeight == 200)
    }
}
