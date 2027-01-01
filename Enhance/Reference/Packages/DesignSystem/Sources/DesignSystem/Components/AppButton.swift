//
//  AppButton.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// The main action on a screen. A wide one fills its form.
public struct AppButton: View {
    private let title: any LocalizedText
    private let isWide: Bool
    private let action: () -> Void
    @Environment(\.locale) private var locale

    public init(title: any LocalizedText, isWide: Bool = false, action: @escaping () -> Void) {
        self.title = title
        self.isWide = isWide
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(verbatim: title.text(in: locale))
                .font(AppFonts.body.weight(.semibold))
                .foregroundStyle(AppColors.onAccent)
                .frame(maxWidth: isWide ? .infinity : nil)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .tint(AppColors.accent)
    }
}

#Preview {
    AppButton(title: L10n.homeWelcome, action: {})
}
