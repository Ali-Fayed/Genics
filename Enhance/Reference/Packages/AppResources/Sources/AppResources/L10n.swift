//
//  L10n.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Every text in the app, so a mistyped key is a compile error. Values live in Localizable.xcstrings.
public enum L10n: String, CaseIterable, LocalizedText {
    case homeWelcome = "home.welcome"
    case homeMessage = "home.message"
    case homeExample = "home.example"
    case homeDetail = "home.detail"
    case homeMissing = "home.missing"
    case homeMissingMessage = "home.missingMessage"
    case settingsTitle = "settings.title"
    case settingsLanguage = "settings.language"
    case settingsAppearance = "settings.appearance"
    case settingsVersion = "settings.version"
    case appearanceSystem = "appearance.system"
    case appearanceLight = "appearance.light"
    case appearanceDark = "appearance.dark"
    case homeTitle = "home.title"
    case actionLoading = "action.loading"
    case usersTitle = "users.title"
    case usersRetry = "users.retry"
    case usersMore = "users.more"
    case usersEmpty = "users.empty"
    case usersError = "users.error"
    case usersLimited = "users.limited"
    case usersSearch = "users.search"
    case onboardingMessage = "onboarding.message"
    case onboardingReadyTitle = "onboarding.readyTitle"
    case onboardingReadyMessage = "onboarding.readyMessage"
    case onboardingNext = "onboarding.next"
    case onboardingStart = "onboarding.start"

    /// The text in the language of a locale, or in the device's language when the app has no text for that locale.
    public func text(in locale: Locale) -> String {
        let bundle = Bundle.module
        let folder = bundle.path(forResource: locale.identifier, ofType: "lproj")
        return (folder.flatMap(Bundle.init(path:)) ?? bundle).localizedString(forKey: rawValue, value: nil, table: nil)
    }
}
