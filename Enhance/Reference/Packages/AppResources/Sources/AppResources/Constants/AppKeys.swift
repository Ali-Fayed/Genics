//
//  AppKeys.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// Persistence and bundle keys are independent of translations and UI identifiers.
public enum AppKeys {
    public static let welcomeFinished = "welcome.finished"
    public static let navigation = "navigation"
    public static let navigationLanguage = "navigation.language"
    public static let languageArgument = "-" + language
    public static let language = "settings.language"
    public static let appearance = "settings.appearance"
    public static let version = "CFBundleShortVersionString"
    public static let build = "CFBundleVersion"
    public static let missing = "–"

    public static func versionText(_ marketing: String, _ build: String) -> String {
        "\(marketing) (\(build))"
    }
}
