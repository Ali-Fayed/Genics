//
//  AppLoading.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// Shown while a screen's content loads.
public struct AppLoading: View {
    public init() {}

    public var body: some View {
        ProgressView { AppText(L10n.actionLoading, style: .secondary) }
            .accessibilityIdentifier(AccessibilityID.loading)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppColors.background)
    }
}

#Preview {
    AppLoading()
}
