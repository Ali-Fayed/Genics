//
//  AppNavigationRow.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// A list row that opens another screen.
public struct AppNavigationRow: View {
    private let title: any LocalizedText
    private let action: () -> Void

    public init(title: any LocalizedText, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: AppDimensions.spacingSmall) {
                AppText(title)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: AppAssets.forward)
                    .foregroundStyle(AppColors.textSecondary)
                    .accessibilityHidden(true)
            }
        }
    }
}

#Preview {
    List { AppNavigationRow(title: L10n.homeWelcome, action: {}) }
}
