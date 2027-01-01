//
//  AppValueRow.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// A row showing a name and a fixed value.
public struct AppValueRow: View {
    private let title: any LocalizedText
    private let value: String

    public init(title: any LocalizedText, value: String) {
        self.title = title
        self.value = value
    }

    public var body: some View {
        LabeledContent {
            AppText(verbatim: value, style: .secondary)
        } label: {
            AppText(title)
        }
    }
}

#Preview {
    Form { AppValueRow(title: L10n.homeWelcome, value: AppLanguage.fallback.nativeName) }
}
