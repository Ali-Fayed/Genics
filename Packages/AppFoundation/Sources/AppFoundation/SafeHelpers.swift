//
//  SafeHelpers.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import os

/// Shared privacy-safe loggers for Githubgenics subsystems.
public enum FoundationLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "comm.product.Genics"

    public static let app = Logger(subsystem: subsystem, category: "app")
    public static let auth = Logger(subsystem: subsystem, category: "auth")
    public static let network = Logger(subsystem: subsystem, category: "network")
    public static let storage = Logger(subsystem: subsystem, category: "storage")
    public static let interface = Logger(subsystem: subsystem, category: "ui")
}

public extension Collection {
    /// Returns the element at `index` if it is within bounds, otherwise `nil`.
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

public extension URL {
    /// Parses an HTTP or HTTPS URL string safely.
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
