//
//  UsersView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import AppResources
import DesignSystem
import SwiftUI

public struct UsersView: View {
    @State private var viewModel: UsersViewModel
    @State private var request = 0
    @State private var search = String()

    private var matches: [UserProfile] {
        search.isEmpty ? viewModel.users : viewModel.users.filter { $0.login.localizedCaseInsensitiveContains(search) }
    }

    public init(viewModel: UsersViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    public var body: some View {
        AppCollection(matches, id: \.id) { user in
            Link(destination: user.profile) { AppText(verbatim: user.login) }
                .accessibilityIdentifier(AccessibilityID.profile(user.id))
        } footer: {
            if viewModel.isLoading {
                AppLoading()
            } else if let error = viewModel.errorText {
                AppText(error, style: .secondary)
                AppButton(title: L10n.usersRetry) { request += 1 }
            } else if viewModel.canLoadMore {
                AppButton(title: L10n.usersMore) { request += 1 }
            }
        } empty: {
            if !viewModel.isLoading && viewModel.errorText == nil { AppText(L10n.usersEmpty) }
        }
        .appNavigationBar(L10n.usersTitle, mode: .inline, search: $search, prompt: L10n.usersSearch,
                          placement: .navigationBarDrawer(displayMode: .always))
        .refreshable { await viewModel.load(refresh: true) }
        .task(id: request) {
            if request > 0 || viewModel.users.isEmpty { await viewModel.load() }
        }
    }
}
