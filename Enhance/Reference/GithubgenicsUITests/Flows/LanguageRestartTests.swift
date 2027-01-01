//
//  LanguageRestartTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import XCTest

final class LanguageRestartTests: XCTestCase {
    @MainActor
    func testRestartsAtHome() {
        let app = XCUIApplication()
        let targetLanguage = AppLanguage.arabic
        app.launchArguments = [AppKeys.languageArgument, AppLanguage.english.rawValue]
        app.launchArguments += ["-welcome.finished", "YES"]
        app.launch()
        let home = app.descendants(matching: .any)[AccessibilityID.homeItem(1)].firstMatch
        XCTAssertTrue(home.waitForExistence(timeout: 10))
        home.tap()
        XCTAssertTrue(app.descendants(matching: .any)[AccessibilityID.itemDetail].firstMatch.waitForExistence(timeout: 5))
        let settings = app.settingsTab(in: .english)
        XCTAssertTrue(settings.waitForExistence(timeout: 5))
        settings.tap()
        app.descendants(matching: .any)[AccessibilityID.language].firstMatch.tap()
        app.buttons[targetLanguage.nativeName].firstMatch.tap()
        XCTAssertTrue(app.tabBars.buttons[L10n.homeTitle.text(in: targetLanguage.locale)].waitForExistence(timeout: 5))
        XCTAssertTrue(home.waitForExistence(timeout: 5))
        XCTAssertTrue(app.tabBars.buttons[L10n.settingsTitle.text(in: targetLanguage.locale)].exists)
    }
}
