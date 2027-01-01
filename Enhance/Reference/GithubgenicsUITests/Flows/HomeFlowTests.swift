//
//  HomeFlowTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import XCTest

/// Opens the second screen from Home, and goes back.
final class HomeFlowTests: XCTestCase {
    @MainActor
    func testItemOpensAndCloses() {
        let app = XCUIApplication()
        app.launchArguments += ["-welcome.finished", "YES"]
        app.launch()
        let row = app.descendants(matching: .any)[AccessibilityID.homeItem(1)].firstMatch
        XCTAssertTrue(row.waitForExistence(timeout: 10))
        row.tap()
        XCTAssertTrue(app.descendants(matching: .any)[AccessibilityID.itemDetail].firstMatch.waitForExistence(timeout: 5))
        app.navigationBars.buttons.firstMatch.tap()
        XCTAssertTrue(row.waitForExistence(timeout: 5))
    }
}
