//
//  HomeCoordinatorTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Presentation
import Testing
@testable import Githubgenics

@Suite("Home navigation")
struct HomeCoordinatorTests {
    @Test("an item opens on top of Home")
    func opensItem() {
        let coordinator = HomeCoordinator()
        coordinator.showItem(id: 3)
        #expect(coordinator.path == [.item(id: 3)])
    }

    @Test("switching tabs preserves Home navigation")
    func preservesHome() {
        let scene = SceneCoordinator(home: HomeCoordinator())
        scene.home.showItem(id: 3)
        scene.selectedTab = .settings
        scene.selectedTab = .home
        #expect(scene.home.path == [.item(id: 3)])
    }
}
