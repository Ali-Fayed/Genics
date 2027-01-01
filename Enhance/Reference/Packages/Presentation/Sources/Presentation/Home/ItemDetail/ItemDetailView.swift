//
//  ItemDetailView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import DesignSystem
import AppResources
import SwiftUI

/// The second screen, pushed from Home.
public struct ItemDetailView: View {
    @State private var viewModel: ItemDetailViewModel

    /// Keeps the first view model it is given, so redrawing the stack doesn't load the item again.
    public init(viewModel: ItemDetailViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    public var body: some View {
        content
            .appNavigationBar()
            .task { await viewModel.load() }
    }

    @ViewBuilder private var content: some View {
        switch viewModel.state {
        case .loading:
            AppLoading()
        case .loaded(let item):
            AppMessage(title: NumberedText(key: .homeExample, number: item.id), message: L10n.homeDetail)
                .accessibilityIdentifier(AccessibilityID.itemDetail)
        case .missing:
            AppMessage(title: L10n.homeMissing, message: L10n.homeMissingMessage)
        }
    }
}
