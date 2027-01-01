//
//  AccessibilityID.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// Stable across languages and shared with the UI tests.
public enum AccessibilityID {
    public static let welcomeNext = "welcome.next"
    public static let homeTab = "tab.home"
    public static let settingsTab = "tab.settings"
    public static let language = "settings.language"
    public static let appearance = "settings.appearance"
    public static let loading = "loading"
    public static let itemDetail = "item.detail"
    public static let users = "home.users"
    public static func profile(_ id: Int) -> String { "users.profile.\(id)" }

    public static func homeItem(_ id: Int) -> String { "home.item.\(id)" }
}
