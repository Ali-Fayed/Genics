//
//  AppNavigationBar.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import SwiftUI

/// A nil title leaves the native back button and toolbar available.
public extension View {
    func appNavigationBar<Leading: View, Principal: View, Trailing: View>(
        _ title: (any LocalizedText)? = nil,
        mode: NavigationBarItem.TitleDisplayMode = .inline,
        hidden: Bool = false,
        hidesBackButton: Bool = false,
        background: Color? = nil,
        search: Binding<String>? = nil,
        prompt: (any LocalizedText)? = nil,
        placement: SearchFieldPlacement = .automatic,
        @ViewBuilder leading: () -> Leading = { EmptyView() },
        @ViewBuilder principal: () -> Principal = { EmptyView() },
        @ViewBuilder trailing: () -> Trailing = { EmptyView() }
    ) -> some View {
        modifier(AppNavigationBar(
            title: title, mode: mode, hidden: hidden, hidesBackButton: hidesBackButton, background: background,
            search: search, prompt: prompt, placement: placement,
            leading: leading(), principal: principal(), trailing: trailing()
        ))
    }
}

private struct AppNavigationBar<Leading: View, Principal: View, Trailing: View>: ViewModifier {
    let title: (any LocalizedText)?
    let mode: NavigationBarItem.TitleDisplayMode
    let hidden: Bool
    let hidesBackButton: Bool
    let background: Color?
    let search: Binding<String>?
    let prompt: (any LocalizedText)?
    let placement: SearchFieldPlacement
    let leading: Leading
    let principal: Principal
    let trailing: Trailing
    @Environment(\.locale) private var locale

    func body(content: Content) -> some View {
        let bar = content
            .navigationTitle(Text(verbatim: title?.text(in: locale) ?? String()))
            .navigationBarTitleDisplayMode(mode)
            .navigationBarBackButtonHidden(hidesBackButton)
            .toolbar(hidden ? .hidden : .automatic, for: .navigationBar)
            .toolbar {
                if Leading.self != EmptyView.self {
                    ToolbarItem(placement: .topBarLeading) { leading }
                }
                if Principal.self != EmptyView.self {
                    ToolbarItem(placement: .principal) { principal }
                }
                if Trailing.self != EmptyView.self {
                    ToolbarItem(placement: .topBarTrailing) { trailing }
                }
            }
        searchableBar(styled(bar))
    }

    @ViewBuilder private func styled(_ bar: some View) -> some View {
        if let background {
            bar.toolbarBackground(background, for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
        } else {
            bar
        }
    }

    @ViewBuilder private func searchableBar(_ bar: some View) -> some View {
        if let search {
            bar.searchable(text: search, placement: placement, prompt: prompt.map { Text(verbatim: $0.text(in: locale)) })
        } else {
            bar
        }
    }
}
