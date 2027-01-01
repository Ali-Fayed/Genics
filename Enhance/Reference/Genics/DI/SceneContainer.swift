//
//  SceneContainer.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Presentation

/// Everything that belongs to one window. Two windows never share navigation.
struct SceneContainer {
    let coordinator: SceneCoordinator
    let homeFactory: HomeFactory
    let homeViewModel: HomeViewModel

    init(app: AppContainer) {
        coordinator = SceneCoordinator(home: HomeCoordinator())
        homeFactory = HomeFactory(repository: app.itemRepository, userRepository: app.userRepository)
        homeViewModel = homeFactory.makeHome(navigator: coordinator.home)
    }
}
