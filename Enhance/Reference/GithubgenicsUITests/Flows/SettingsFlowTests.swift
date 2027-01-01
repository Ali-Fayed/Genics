//
//  SettingsFlowTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import XCTest

extension XCUIApplication {
    /// A pushed screen can expose the native tab by localized label alone.
    @MainActor
    func settingsTab(in language: AppLanguage) -> XCUIElement {
        let buttons = tabBars.buttons
        let identified = buttons[AccessibilityID.settingsTab]
        if identified.exists { return identified }
        return buttons[L10n.settingsTitle.text(in: language.locale)]
    }
}

/// Opens the app and goes to Settings.
final class SettingsFlowTests: XCTestCase {
    @MainActor
    func testSettingsOpensFromHome() {
        let app = XCUIApplication()
        app.launchArguments = [AppKeys.languageArgument, AppLanguage.fallback.rawValue]
        app.launchArguments += ["-welcome.finished", "YES"]
        app.launch()
        let settings = app.settingsTab(in: .fallback)
        XCTAssertTrue(settings.waitForExistence(timeout: 10))
        settings.tap()
        XCTAssertTrue(app.descendants(matching: .any)[AccessibilityID.appearance].waitForExistence(timeout: 5))
    }
}
