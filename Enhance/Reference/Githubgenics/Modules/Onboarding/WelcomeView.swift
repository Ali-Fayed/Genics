//
//  WelcomeView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// Pages that introduce the app.
struct WelcomeView: View {
    let onFinish: () -> Void
    @State private var index = 0
    @Environment(\.locale) private var locale

    private var page: WelcomePage { WelcomePage.all[index] }
    private var isLast: Bool { index == WelcomePage.all.count - 1 }

    var body: some View {
        ScrollView {
            WelcomePageView(page: page)
                .padding(24)
                .containerRelativeFrame(.vertical)
        }
        .scrollBounceBehavior(.basedOnSize)
        .safeAreaInset(edge: .bottom) {
            Button(action: next) {
                Text(verbatim: (isLast ? L10n.onboardingStart : L10n.onboardingNext).text(in: locale)).frame(maxWidth: 360)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding(24)
            .accessibilityIdentifier(AccessibilityID.welcomeNext)
        }
    }

    /// Shows the next page.
    private func next() {
        if isLast { onFinish() } else { index += 1 }
    }
}

#Preview {
    WelcomeView {}
}
