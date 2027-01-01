//
//  SettingsView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import DesignSystem
import AppResources
import SwiftUI

/// Language, appearance and app version.
public struct SettingsView: View {
    let viewModel: SettingsViewModel

    public init(viewModel: SettingsViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        Form {
            AppPicker(
                title: L10n.settingsLanguage,
                options: AppLanguage.allCases,
                selection: Binding(get: { viewModel.settings.language }, set: viewModel.didSelectLanguage),
                label: { AppText(verbatim: $0.nativeName) }
            )
            .accessibilityIdentifier(AccessibilityID.language)
            AppPicker(
                title: L10n.settingsAppearance,
                options: AppAppearance.allCases,
                selection: Binding(get: { viewModel.settings.appearance }, set: viewModel.didSelectAppearance),
                label: { AppText($0.label) }
            )
            .accessibilityIdentifier(AccessibilityID.appearance)
            AppValueRow(title: L10n.settingsVersion, value: viewModel.version.text)
        }
        .appListBackground()
        .appNavigationBar(L10n.settingsTitle)
    }
}

private extension AppAppearance {
    /// The name shown in the picker.
    var label: L10n {
        switch self {
        case .system: .appearanceSystem
        case .light: .appearanceLight
        case .dark: .appearanceDark
        }
    }
}
