//
//  L10n.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Typed localization keys backed by `Localizable.xcstrings` in `AppResources`.
public enum L10n: String, CaseIterable, Sendable {
    // Authentication
    case authSignInWithGitHub = "auth.signInWithGitHub"
    case authGuestMode = "auth.guestMode"
    case authPrivacyPolicy = "auth.privacyPolicy"
    case authTermsOfUse = "auth.termsOfUse"
    case authSignInFailedTitle = "auth.signInFailedTitle"
    case authSignInFailedMessage = "auth.signInFailedMessage"
    case authDismiss = "auth.dismiss"
    case authCancel = "auth.cancel"
    case authContinue = "auth.continue"

    // Navigation & Tabs
    case tabHome = "tab.home"
    case tabExplore = "tab.explore"
    case tabBookmarks = "tab.bookmarks"
    case tabProfile = "tab.profile"

    // Home & Explore
    case homeFeatures = "home.features"
    case homeMyWork = "home.myWork"
    case exploreTrendingSwift = "explore.trendingSwift"
    case exploreTopRepositories = "explore.topRepositories"
    case explorePopular = "explore.popular"

    // Search & Lists
    case searchPlaceholder = "search.placeholder"
    case emptyNoResults = "empty.noResults"
    case emptyNoBookmarks = "empty.noBookmarks"
    case actionRetry = "action.retry"
    case actionSave = "action.save"
    case actionShare = "action.share"
    case actionDelete = "action.delete"
    case actionOpenInSafari = "action.openInSafari"

    // Network & Errors
    case networkOfflineTitle = "network.offlineTitle"
    case networkOfflineMessage = "network.offlineMessage"
    case networkErrorTitle = "network.errorTitle"
    case networkTryAgain = "network.tryAgain"
    case networkOK = "network.ok"

    // Settings
    case settingsTitle = "settings.title"
    case settingsDarkMode = "settings.darkMode"
    case settingsLanguage = "settings.language"
    case settingsSignOut = "settings.signOut"
    case settingsVersion = "settings.version"

    /// Localized string for the current locale.
    public var localized: String {
        NSLocalizedString(rawValue, tableName: nil, bundle: .module, value: rawValue, comment: "")
    }

    /// Localized string for a specific language code (`"en"`, `"ar"`).
    public func text(forLanguageCode code: String) -> String {
        if let path = Bundle.module.path(forResource: code, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            return bundle.localizedString(forKey: rawValue, value: rawValue, table: nil)
        }
        return localized
    }
}
