//
//  AppIconButton.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// A button with only a symbol, which always has a spoken label.
public struct AppIconButton: View {
    private let symbol: String
    private let label: any LocalizedText
    private let action: () -> Void
    @Environment(\.locale) private var locale

    public init(symbol: String, label: any LocalizedText, action: @escaping () -> Void) {
        self.symbol = symbol
        self.label = label
        self.action = action
    }

    public var body: some View {
        Button(label.text(in: locale), systemImage: symbol, action: action)
            .labelStyle(.iconOnly)
    }
}

#Preview {
    AppIconButton(symbol: AppAssets.settings, label: L10n.homeWelcome, action: {})
}
