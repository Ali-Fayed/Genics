//
//  AppMessage.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// A centred title and message, for welcome and empty screens.
public struct AppMessage: View {
    private let title: any LocalizedText
    private let message: any LocalizedText

    public init(title: any LocalizedText, message: any LocalizedText) {
        self.title = title
        self.message = message
    }

    public var body: some View {
        VStack(spacing: AppDimensions.spacingSmall) {
            AppText(title, style: .title)
            AppText(message, style: .secondary)
        }
        .multilineTextAlignment(.center)
        .padding(AppDimensions.spacingLarge)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColors.background)
    }
}

#Preview {
    AppMessage(title: L10n.homeWelcome, message: L10n.homeMessage)
}
