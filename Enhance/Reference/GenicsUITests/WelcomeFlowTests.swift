//
//  WelcomeFlowTests.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import AppResources
import XCTest

final class WelcomeFlowTests: XCTestCase {
    @MainActor
    func testWelcomeComesFirstAndEnds() {
        let app = XCUIApplication()
        app.launchArguments = ["-welcome.finished", "NO"]
        app.launch()
        let next = app.descendants(matching: .any)[AccessibilityID.welcomeNext].firstMatch
        XCTAssertTrue(next.waitForExistence(timeout: 10))
        next.tap()
        next.tap()
        XCTAssertTrue(next.waitForNonExistence(timeout: 5))
    }
}
