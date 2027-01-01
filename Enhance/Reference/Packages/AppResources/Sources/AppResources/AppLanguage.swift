//
//  AppLanguage.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Languages the app can be shown in. Raw values match the String Catalog.
public enum AppLanguage: String, CaseIterable, Sendable {
    case english = "en"
    case arabic = "ar"

    /// Used when the device has no language in common with the app.
    public static let fallback: AppLanguage = .english

    /// The language's name in that language, which is never translated.
    public var nativeName: String {
        switch self {
        case .english: "English"
        case .arabic: "العربية"
        }
    }

    /// Formats dates and numbers, and tells the design system which language to show.
    public var locale: Locale { Locale(identifier: rawValue) }

    /// Whether the interface is mirrored.
    public var isRightToLeft: Bool {
        Locale.Language(identifier: rawValue).characterDirection == .rightToLeft
    }
}
