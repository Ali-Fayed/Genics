//
//  AppText.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// All text in the app. Changing a style here changes every screen.
public struct AppText: View {
    /// The available text styles.
    public enum Style: Sendable {
        case title, body, secondary
    }

    private let content: any LocalizedText
    private let style: Style
    @Environment(\.locale) private var locale

    /// Translated text.
    public init(_ content: any LocalizedText, style: Style = .body) {
        self.content = content
        self.style = style
    }

    /// Text that is never translated.
    public init(verbatim text: String, style: Style = .body) {
        self.init(VerbatimText(text), style: style)
    }

    public var body: some View {
        Text(verbatim: content.text(in: locale))
            .font(style == .title ? AppFonts.title : AppFonts.body)
            .foregroundStyle(style == .secondary ? AppColors.textSecondary : AppColors.textPrimary)
    }
}

#Preview {
    AppText(L10n.homeWelcome, style: .title)
}
