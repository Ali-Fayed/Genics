//
//  AppLogger.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import os

/// Centralized privacy-safe loggers for Githubgenics subsystems.
enum AppLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "comm.product.Genics"

    static let app = Logger(subsystem: subsystem, category: "app")
    static let auth = Logger(subsystem: subsystem, category: "auth")
    static let network = Logger(subsystem: subsystem, category: "network")
    static let storage = Logger(subsystem: subsystem, category: "storage")
    static let interface = Logger(subsystem: subsystem, category: "ui")
}

extension Collection {
    /// Returns the element at `index` if it is within bounds, otherwise `nil`.
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

extension URL {
    /// Parses an HTTP or HTTPS URL string safely for Safari or web views.
    static func safeHTTPURL(from string: String?) -> URL? {
        guard
            let trimmed = string?.trimmingCharacters(in: .whitespacesAndNewlines),
            !trimmed.isEmpty,
            let url = URL(string: trimmed),
            let scheme = url.scheme?.lowercased(),
            scheme == "https" || scheme == "http"
        else {
            return nil
        }
        return url
    }
}
