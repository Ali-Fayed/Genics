//
//  DesignSystemTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import DesignSystem
import Testing
import UIKit
@testable import Githubgenics

struct DesignSystemTests {

    @Test("Colour tokens resolve from the compiled catalog or fall back to their palette")
    func everyColourTokenResolves() {
        let bundle = Bundle(for: AppDelegate.self)
        let catalogNames: Set<String> = [
            "background", "surface", "textPrimary", "textInverse", "textSecondary",
            "accent", "mutedTint", "actionButton", "refreshTint", "alertTint",
            "buttonBackground", "sectionMuted"
        ]
        for token in AppColors.Token.allCases {
            if catalogNames.contains(token.rawValue) {
                #expect(
                    UIColor(named: token.rawValue, in: bundle, compatibleWith: nil) != nil,
                    "Missing Colors.xcassets entry for \(token.rawValue)"
                )
            }
            let resolved = AppColors.uiColor(token)
            var red: CGFloat = 0
            var green: CGFloat = 0
            var blue: CGFloat = 0
            var alpha: CGFloat = 0
            #expect(resolved.getRed(&red, green: &green, blue: &blue, alpha: &alpha))
        }
    }

    @Test("Renamed picture assets resolve from their feature folders")
    func featurePictureAssetsResolve() {
        let bundle = Bundle(for: AppDelegate.self)
        for name in [
            "githubLogo", "githubWebsite", "issues", "ownerAvatar", "searchIssues",
            "searchUsers", "searchRepositories", "organizations", "users",
            "repositories", "starred", "favoriteStar", "favoriteStarSelected"
        ] {
            #expect(UIImage(named: name, in: bundle, compatibleWith: nil) != nil, "Missing asset \(name)")
        }
    }

    @Test("Condition label is hidden by default and centres itself in its container")
    @MainActor
    func conditionLabelCentersItself() {
        let label = AppConditionLabel()
        #expect(label.isHidden)
        #expect(label.textAlignment == .center)
        #expect(label.font == AppFonts.conditionMessage)

        let container = UIView(frame: CGRect(x: 0, y: 0, width: 400, height: 600))
        label.placeCentered(in: container)
        #expect(label.frame == CGRect(x: 100, y: 200, width: 200, height: AppDimensions.conditionLabelHeight))
    }

    @Test("Section header uses the section font, inset and height tokens")
    @MainActor
    func sectionHeaderUsesTokens() {
        let header = AppSectionHeader(width: 320, title: "Features")
        #expect(header.title == "Features")
        #expect(header.frame.height == AppDimensions.sectionHeaderHeight)
        header.layoutIfNeeded()
        let titleLabel = header.subviews.compactMap { $0 as? UILabel }.first
        #expect(titleLabel?.font == AppFonts.sectionHeader)
        #expect(titleLabel?.frame.minX == AppDimensions.spacingMedium)
        #expect(titleLabel?.frame.minY == AppDimensions.sectionHeaderTitleTop)
    }

    @Test("Favourite tint check distinguishes starred and unstarred colours")
    func favouriteTintCheck() {
        #expect(AppColors.isFavoriteTint(AppColors.uiColor(.favorite)))
        #expect(!AppColors.isFavoriteTint(AppColors.uiColor(.disabledTint)))
        #expect(!AppColors.isFavoriteTint(nil))
    }
}
