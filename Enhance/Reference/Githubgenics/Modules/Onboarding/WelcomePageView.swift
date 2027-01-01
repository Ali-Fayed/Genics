//
//  WelcomePageView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// One welcome page: a picture, a title and a short text.
struct WelcomePageView: View {
    let page: WelcomePage
    @Environment(\.locale) private var locale

    var body: some View {
        VStack(spacing: 16) {
            switch page {
            case .welcome:
                Image(.launchLogo).resizable().scaledToFit().frame(width: 96, height: 96).accessibilityHidden(true)
                texts(title: L10n.homeWelcome.text(in: locale), message: L10n.onboardingMessage.text(in: locale))
            case .ready:
                symbol(AppAssets.done)
                texts(title: L10n.onboardingReadyTitle.text(in: locale), message: L10n.onboardingReadyMessage.text(in: locale))
            }
        }
        .frame(maxWidth: 480)
    }

    private func symbol(_ name: String) -> some View {
        Image(systemName: name).font(.system(size: 56)).foregroundStyle(.tint).accessibilityHidden(true)
    }

    @ViewBuilder
    private func texts(title: String, message: String) -> some View {
        Text(verbatim: title).font(.title2.bold()).multilineTextAlignment(.center).accessibilityAddTraits(.isHeader)
        if !message.isEmpty {
            Text(verbatim: message).foregroundStyle(.secondary).multilineTextAlignment(.center)
        }
    }
}

#Preview {
    WelcomePageView(page: .welcome)
}
