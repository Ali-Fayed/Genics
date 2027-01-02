//
//  AppSettings.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import AppResources

/// Everything the user can change in Settings.
public nonisolated struct AppSettings: Equatable, Sendable {
    public var language: AppLanguage
    public var appearance: AppAppearance

    public init(language: AppLanguage, appearance: AppAppearance) {
        self.language = language
        self.appearance = appearance
    }
}
