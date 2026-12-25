//
//  Matthew_LonisUITests.swift
//  Matthew LonisUITests
//
//  Created by Matthew Lonis on 2/1/20.
//  Copyright © 2020 Matthew Lonis. All rights reserved.
//

import XCTest

// These stay on XCTest because Swift Testing has no equivalent of `measure(metrics:)`.
final class Matthew_LonisUITests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    @MainActor
    func testTabsShowTheirContent() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.staticTexts["Matthew"].waitForExistence(timeout: 10))

        // Look tabs up as plain buttons: on iPad they are not inside a `tabBars` element.
        app.buttons["Second"].firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Second View"].waitForExistence(timeout: 5))

        app.buttons["First"].firstMatch.tap()
        XCTAssertTrue(app.staticTexts["Matthew"].waitForExistence(timeout: 5))
    }

    @MainActor
    func testLaunchPerformance() {
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
}
