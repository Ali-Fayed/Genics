//
//  AppColors.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
#if canImport(UIKit)
import SwiftUI
import UIKit
#endif

/// Every colour in the app, named after its job.
///
/// Light and dark values live in `Githubgenics/Assets/Colors.xcassets`.
/// The palettes here are the same values, used when a bundle catalog is unavailable.
public enum AppColors {
    /// One light and one dark sRGB value for a colour token.
    public struct Palette: Equatable, Hashable, Sendable {
        /// Colour in light mode.
        public let light: Value
        /// Colour in dark mode.
        public let dark: Value

        /// Creates a light and dark colour pair.
        public init(light: Value, dark: Value) {
            self.light = light
            self.dark = dark
        }
    }

    /// One sRGB colour, with components between 0 and 1.
    public struct Value: Equatable, Hashable, Sendable {
        /// Red component.
        public let red: Double
        /// Green component.
        public let green: Double
        /// Blue component.
        public let blue: Double
        /// Alpha component.
        public let alpha: Double

        /// Creates an sRGB colour value.
        public init(red: Double, green: Double, blue: Double, alpha: Double = 1) {
            self.red = red
            self.green = green
            self.blue = blue
            self.alpha = alpha
        }
    }

    /// Every semantic colour in the app.
    public enum Token: String, CaseIterable, Sendable {
        case background
        case surface
        case textPrimary
        case textInverse
        case textSecondary
        case accent
        case mutedTint
        case actionButton
        case refreshTint
        case alertTint
        case favorite
        case disabledTint
        case systemBackground
        case buttonBackground
        case sectionMuted

        /// The light and dark sRGB values for this token.
        public var palette: Palette {
            switch self {
            case .background:
                return Palette(
                    light: Value(red: 1, green: 1, blue: 1),
                    dark: Value(red: 0.096, green: 0.098, blue: 0.117)
                )
            case .surface:
                return Palette(
                    light: Value(red: 1, green: 1, blue: 1),
                    dark: Value(red: 0.138, green: 0.146, blue: 0.152)
                )
            case .textPrimary:
                return Palette(
                    light: Value(red: 0, green: 0, blue: 0),
                    dark: Value(red: 1, green: 1, blue: 1)
                )
            case .textInverse:
                return Palette(
                    light: Value(red: 1, green: 1, blue: 1),
                    dark: Value(red: 0, green: 0, blue: 0)
                )
            case .textSecondary:
                let grey = Value(red: 0.572549, green: 0.572549, blue: 0.572549)
                return Palette(light: grey, dark: grey)
            case .accent:
                let blue = Value(red: 0, green: 0.46, blue: 0.89)
                return Palette(light: blue, dark: blue)
            case .mutedTint:
                let tint = Value(red: 0.329, green: 0.324, blue: 0.478, alpha: 0.33)
                return Palette(light: tint, dark: tint)
            case .actionButton:
                let colour = Value(red: 0.2, green: 0.196078, blue: 0.984314)
                return Palette(light: colour, dark: colour)
            case .refreshTint:
                let white = Value(red: 1, green: 1, blue: 1)
                return Palette(light: white, dark: white)
            case .alertTint:
                let black = Value(red: 0, green: 0, blue: 0)
                return Palette(light: black, dark: black)
            case .favorite:
                let red = Value(red: 1, green: 0.231373, blue: 0.188235)
                return Palette(light: red, dark: red)
            case .disabledTint:
                let grey = Value(red: 0.831373, green: 0.831373, blue: 0.854902)
                return Palette(light: grey, dark: grey)
            case .systemBackground:
                return Palette(
                    light: Value(red: 1, green: 1, blue: 1),
                    dark: Value(red: 0.109804, green: 0.109804, blue: 0.117647)
                )
            case .buttonBackground:
                return Palette(
                    light: Value(red: 1, green: 1, blue: 1),
                    dark: Value(red: 0.093, green: 0.101, blue: 1)
                )
            case .sectionMuted:
                let grey = Value(red: 0.476, green: 0.476, blue: 0.476)
                return Palette(light: grey, dark: grey)
            }
        }
    }

#if canImport(UIKit)
    /// The colour behind screens and tables.
    public static let background = color(.background)
    /// The raised surface behind detail content.
    public static let surface = color(.surface)
    /// The main text colour.
    public static let textPrimary = color(.textPrimary)
    /// Text and indicators on a dark foreground.
    public static let textInverse = color(.textInverse)
    /// Muted text and inactive icons.
    public static let textSecondary = color(.textSecondary)
    /// Buttons, links and interactive highlights.
    public static let accent = color(.accent)

    /// Returns the UIKit colour for a named token, or its palette fallback.
    public static func uiColor(_ token: Token) -> UIColor {
        if let named = UIColor(named: token.rawValue, in: .main, compatibleWith: nil) {
            return named
        }
        return dynamicColor(for: token)
    }

    /// Returns the SwiftUI colour for a named token.
    public static func color(_ token: Token) -> Color {
        Color(uiColor: uiColor(token))
    }

    /// Reports whether a tint is the favourite (starred) colour.
    public static func isFavoriteTint(_ colour: UIColor?) -> Bool {
        guard let colour else { return false }
        let expected = fallbackFavorite
        return colour.cgColor == expected.cgColor
    }

    /// The system red used for a starred repository, without a catalog lookup.
    public static let fallbackFavorite = UIColor.systemRed
    /// The system grey used for an unstarred repository, without a catalog lookup.
    public static let fallbackDisabled = UIColor.lightGray

    private static func dynamicColor(for token: Token) -> UIColor {
        switch token {
        case .favorite:
            return fallbackFavorite
        case .disabledTint:
            return fallbackDisabled
        case .systemBackground:
            return UIColor.systemBackground
        default:
            let palette = token.palette
            return UIColor { traits in
                let value = traits.userInterfaceStyle == .dark ? palette.dark : palette.light
                return UIColor(
                    red: CGFloat(value.red),
                    green: CGFloat(value.green),
                    blue: CGFloat(value.blue),
                    alpha: CGFloat(value.alpha)
                )
            }
        }
    }
#endif
}
