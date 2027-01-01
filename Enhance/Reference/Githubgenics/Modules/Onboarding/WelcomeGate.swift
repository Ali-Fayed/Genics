//
//  WelcomeGate.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

extension View {
    /// Shows the welcome pages first, until someone has finished them.
    func startsWithWelcome() -> some View {
        modifier(WelcomeGate())
    }
}

/// Remembers that the welcome pages were finished. UI tests skip them with the launch argument `-welcome.finished YES`.
private struct WelcomeGate: ViewModifier {
    @State private var isFinished = UserDefaults.standard.bool(forKey: AppKeys.welcomeFinished)

    func body(content: Content) -> some View {
        if isFinished {
            content
        } else {
            WelcomeView {
                UserDefaults.standard.set(true, forKey: AppKeys.welcomeFinished)
                isFinished = true
            }
        }
    }
}
