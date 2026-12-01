//
//  AppConfigTests.swift
//  MovesTests
//

import XCTest
@testable import Moves

final class AppConfigTests: XCTestCase {

    func testBaseURLGetsTrailingSlash() {
        let config = AppConfig(infoDictionary: ["MovesAPIBaseURL": "https://example.test/mobileapp_api"])
        XCTAssertEqual(config.apiBaseURL, "https://example.test/mobileapp_api/")
        XCTAssertEqual(config.apiURL, "https://example.test/mobileapp_api/api/")
    }

    func testMissingKeysAreEmptyStrings() {
        let config = AppConfig(infoDictionary: [:])
        XCTAssertEqual(config.apiKey, "")
        XCTAssertEqual(config.googleMapsAPIKey, "")
    }

    /// Guards the xcconfig -> Info.plist plumbing: the host app's Info.plist must carry a
    /// fully expanded https URL (no unexpanded $(VAR) and no "//" truncated by xcconfig comments).
    func testHostAppInfoPlistHasExpandedAPIBaseURL() throws {
        let raw = try XCTUnwrap(Bundle.main.object(forInfoDictionaryKey: "MovesAPIBaseURL") as? String)
        XCTAssertFalse(raw.contains("$("), "unexpanded build setting in \(raw)")
        let url = try XCTUnwrap(URL(string: AppConfig.current.apiURL))
        XCTAssertEqual(url.scheme, "https")
        XCTAssertNotNil(url.host)
        XCTAssertTrue(url.path.hasSuffix("/api"), url.absoluteString)
    }
}
