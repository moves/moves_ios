//
//  AppConfig.swift
//  Moves
//
//  Build-time configuration (API host, keys) read from Info.plist, which is filled
//  from Config/*.xcconfig per build configuration. Don't hardcode hosts or keys elsewhere.
//

import Foundation

struct AppConfig {

    enum Key: String {
        case apiBaseURL = "MovesAPIBaseURL"
        case apiKey = "MovesAPIKey"
        case googleMapsAPIKey = "GoogleMapsAPIKey"
    }

    /// Configuration of the running app.
    static let current = AppConfig(infoDictionary: Bundle.main.infoDictionary ?? [:])

    private let info: [String: Any]

    init(infoDictionary: [String: Any]) {
        self.info = infoDictionary
    }

    /// Root of the backend, e.g. `https://app.movesapp.io/mobileapp_api/` (always ends in `/`).
    /// Profile/media paths returned by the API are relative to this.
    var apiBaseURL: String {
        let raw = string(.apiBaseURL)
        precondition(!raw.isEmpty, "MovesAPIBaseURL missing: check MOVES_API_BASE_URL in Config/*.xcconfig")
        return raw.hasSuffix("/") ? raw : raw + "/"
    }

    /// Endpoint root, e.g. `https://app.movesapp.io/mobileapp_api/api/`.
    var apiURL: String { apiBaseURL + "api/" }

    /// Value for the `Api-Key` request header. Empty if Config/Secrets.xcconfig is missing.
    var apiKey: String { string(.apiKey) }

    /// Google Maps / Places key. Empty if Config/Secrets.xcconfig is missing.
    var googleMapsAPIKey: String { string(.googleMapsAPIKey) }

    private func string(_ key: Key) -> String {
        (info[key.rawValue] as? String)?.trimmingCharacters(in: .whitespaces) ?? ""
    }
}
