//
//  SceneCoordinatorTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Presentation
import Foundation
import Testing
@testable import Githubgenics

@Suite("Reopening a window")
struct SceneCoordinatorTests {
    @Test("a window reopens where it was")
    func restoresState() {
        let first = SceneCoordinator(home: HomeCoordinator())
        first.home.showItem(id: 2)
        first.selectedTab = .settings
        let second = SceneCoordinator(home: HomeCoordinator())
        second.restore(from: first.encodedState())
        #expect(second.selectedTab == .settings)
        #expect(second.home.path == [.item(id: 2)])
    }

    @Test("missing or damaged data leaves the window on Home", arguments: [nil, Data("x".utf8)])
    func ignoresDamagedState(data: Data?) {
        let coordinator = SceneCoordinator(home: HomeCoordinator())
        coordinator.restore(from: data)
        #expect(coordinator.home.path.isEmpty)
    }
}
