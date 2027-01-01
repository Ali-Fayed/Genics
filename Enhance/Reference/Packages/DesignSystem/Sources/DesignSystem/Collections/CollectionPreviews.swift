//
//  CollectionPreviews.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

#Preview {
    NavigationStack {
        AppCollection(AppLanguage.allCases, id: \.self, layout: .lazyHStack, spacing: AppDimensions.spacingLarge) { language in
            AppText(verbatim: language.nativeName)
        }
        .appNavigationBar(L10n.homeWelcome, mode: .inline) {
            Image(systemName: AppAssets.home)
        } trailing: {
            Image(systemName: AppAssets.settings)
        }
    }
}

#Preview {
    NavigationStack {
        AppCollection(
            Array(1...16),
            id: \.self,
            layout: .lazyVGrid(columns: [GridItem(.adaptive(minimum: 140))]),
            spacing: AppDimensions.spacingLarge
        ) { number in
            AppText(verbatim: number.formatted())
        }
        .appNavigationBar(L10n.homeWelcome, mode: .large, background: AppColors.background)
    }
}
