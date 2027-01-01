//
//  AppContainer.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import DataLayer
import Domain
import Foundation
import Presentation

/// Composition root wiring app-wide dependencies via initializer injection.
@MainActor
final class AppContainer {
    let tokenManager: TokenManager
    let databaseManager: DataBaseManger
    let hapticsManager: HapticsManger
    let networkingManager: NetworkingManger
    let networkMonitor: GitNetworkMonitor
    let networkReachability: GitNetwrokReachability
    let alertPresenter: CustomViews
    let settingsRepository: any SettingsRepositoryProtocol

    /// Creates the app container with explicit dependencies.
    init(
        tokenManager: TokenManager = TokenManager.shared,
        databaseManager: DataBaseManger = DataBaseManger.shared,
        hapticsManager: HapticsManger = HapticsManger.shared,
        networkingManager: NetworkingManger = NetworkingManger.shared,
        networkMonitor: GitNetworkMonitor = GitNetworkMonitor.shared,
        networkReachability: GitNetwrokReachability = GitNetwrokReachability.shared,
        alertPresenter: CustomViews = CustomViews.shared,
        settingsRepository: any SettingsRepositoryProtocol = UserDefaultsSettingsRepository()
    ) {
        self.tokenManager = tokenManager
        self.databaseManager = databaseManager
        self.hapticsManager = hapticsManager
        self.networkingManager = networkingManager
        self.networkMonitor = networkMonitor
        self.networkReachability = networkReachability
        self.alertPresenter = alertPresenter
        self.settingsRepository = settingsRepository
    }
}
