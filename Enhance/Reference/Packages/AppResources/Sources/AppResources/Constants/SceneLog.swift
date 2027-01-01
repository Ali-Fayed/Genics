//
//  SceneLog.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import OSLog

/// Centralized log messages for window lifecycle events.
public enum SceneLog {
    private static let logger = Logger(subsystem: Bundle.main.bundleIdentifier ?? "app", category: "Scene")

    public static func opened() { logger.debug("Window opened") }
    public static func active() { logger.debug("Window active") }
    public static func inactive() { logger.debug("Window inactive") }
    public static func background() { logger.debug("Window in the background") }
}
