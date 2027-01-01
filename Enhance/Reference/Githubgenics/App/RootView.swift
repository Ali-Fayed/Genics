//
//  RootView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Presentation
import AppResources
import DesignSystem
import SwiftUI

/// Every window starts a fresh interface when the shared language changes.
struct RootView: View {
    let container: AppContainer
    @State private var isUpdating = false

    var body: some View {
        let settings = container.settings.settings
        AppTabView(container: container)
            .id(settings.language)
            .disabled(isUpdating)
            .accessibilityHidden(isUpdating)
            .overlay {
                if isUpdating {
                    AppLoading()
                        .ignoresSafeArea()
                        .task(id: settings) {
                            // Keep the transition legible even on a fast settings update.
                            try? await Task.sleep(for: .milliseconds(400))
                            if !Task.isCancelled { isUpdating = false }
                        }
                }
            }
            .onChange(of: settings) { isUpdating = true }
            .startsWithWelcome()
            .appPreferences(settings)
    }
}

#Preview {
    RootView(container: AppContainer())
}
