//
//  HomeView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import DesignSystem
import AppResources
import SwiftUI

/// The first screen: a list whose rows open the second screen.
public struct HomeView: View {
    let viewModel: HomeViewModel

    public init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
    }

    public var body: some View {
        AppCollection(viewModel.items ?? [], id: \.id) { item in
            AppNavigationRow(title: NumberedText(key: .homeExample, number: item.id)) {
                viewModel.didTapItem(item)
            }
            .accessibilityIdentifier(AccessibilityID.homeItem(item.id))
        } header: {
            AppNavigationRow(title: L10n.usersTitle, action: viewModel.didTapUsers)
                .accessibilityIdentifier(AccessibilityID.users)
            AppText(L10n.homeMessage, style: .secondary)
        }
        .appNavigationBar(L10n.homeWelcome, mode: .large)
        .task { await viewModel.load() }
    }
}
