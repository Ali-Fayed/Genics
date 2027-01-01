//
//  AppPreferences.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import DesignSystem
import AppResources
import SwiftUI

extension View {
    /// Applies the chosen language, its direction, and light or dark to everything inside.
    public func appPreferences(_ settings: AppSettings) -> some View {
        environment(\.locale, settings.language.locale)
            .environment(\.layoutDirection, settings.language.isRightToLeft ? .rightToLeft : .leftToRight)
            .preferredColorScheme(settings.appearance.colorScheme)
            .tint(AppColors.accent)
    }
}

private extension AppAppearance {
    /// Nil follows the device.
    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}
