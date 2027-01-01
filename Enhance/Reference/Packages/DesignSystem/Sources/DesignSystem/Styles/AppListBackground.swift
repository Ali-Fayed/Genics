//
//  AppListBackground.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import SwiftUI

extension View {
    /// Shows the app's background behind a list or form, instead of the system's grey.
    public func appListBackground() -> some View {
        scrollContentBackground(.hidden)
            .background(AppColors.background)
    }
}
