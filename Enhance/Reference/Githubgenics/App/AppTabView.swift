//
//  AppTabView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Presentation
import AppResources
import SwiftUI

/// Each window owns its tabs and navigation. The shared settings survive an interface restart.
struct AppTabView: View {
    private let settings: SettingsViewModel
    @State private var scene: SceneContainer
    @SceneStorage(AppKeys.navigation) private var savedNavigation: Data?
    @SceneStorage(AppKeys.navigationLanguage) private var savedLanguage = String()

    init(container: AppContainer) {
        settings = container.settings
        _scene = State(initialValue: SceneContainer(app: container))
    }

    private var home: some View {
        HomeFlowView(coordinator: scene.coordinator.home, viewModel: scene.homeViewModel, factory: scene.homeFactory)
    }

    private var preferences: some View {
        NavigationStack { SettingsView(viewModel: settings) }
    }

    private var tabs: some View {
        let locale = settings.settings.language.locale
        let homeTitle = L10n.homeTitle.text(in: locale)
        let settingsTitle = L10n.settingsTitle.text(in: locale)
        @Bindable var coordinator = scene.coordinator
        return TabView(selection: $coordinator.selectedTab) {
            home.tabItem { Label(homeTitle, systemImage: AppAssets.home) }.tag(AppTab.home)
            preferences.tabItem { Label(settingsTitle, systemImage: AppAssets.settings) }.tag(AppTab.settings)
        }
    }

    var body: some View {
        tabs
            .task {
                let language = settings.settings.language.rawValue
                if savedLanguage == language {
                    scene.coordinator.restore(from: savedNavigation)
                } else {
                    savedNavigation = nil
                    savedLanguage = language
                }
            }
            .onChange(of: scene.coordinator.state) { savedNavigation = scene.coordinator.encodedState() }
    }
}
