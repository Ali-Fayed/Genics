//
//  CoordinatorTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Presentation
import CoordinatorKit
import Testing
@testable import Githubgenics

@Suite("Moving between screens")
struct CoordinatorTests {
    @Test("the same screen never opens twice in a row")
    func opensOnce() {
        let coordinator = HomeCoordinator()
        coordinator.push(.item(id: 2))
        coordinator.push(.item(id: 2))
        #expect(coordinator.path == [.item(id: 2)])
    }

    @Test("going back removes one screen, and does nothing on the first")
    func goesBack() {
        let coordinator = HomeCoordinator()
        coordinator.path = [.item(id: 1), .item(id: 2)]
        coordinator.pop()
        #expect(coordinator.path == [.item(id: 1)])
        coordinator.pop()
        coordinator.pop()
        #expect(coordinator.path.isEmpty)
    }

    @Test("going back to the start removes every screen")
    func goesToRoot() {
        let coordinator = HomeCoordinator()
        coordinator.path = [.item(id: 1), .item(id: 2)]
        coordinator.popToRoot()
        #expect(coordinator.path.isEmpty)
    }
}
