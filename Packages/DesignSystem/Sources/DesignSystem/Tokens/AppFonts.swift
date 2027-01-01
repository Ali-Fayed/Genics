//
//  AppFonts.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

#if canImport(UIKit)
import UIKit

/// Named fonts used across the app. All of them follow the user's text size.
public enum AppFonts {
    /// Font of a table section header.
    public static let sectionHeader = UIFont.systemFont(ofSize: 20, weight: .semibold)
    /// Font of a centred empty-state or search prompt.
    public static let conditionMessage = UIFont.systemFont(ofSize: 21, weight: .medium)
    /// Standard body font.
    public static let body = UIFont.preferredFont(forTextStyle: .body)
    /// Large title font.
    public static let title = UIFont.preferredFont(forTextStyle: .largeTitle)
}
#endif
