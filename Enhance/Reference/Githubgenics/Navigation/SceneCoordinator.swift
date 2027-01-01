//
//  SceneCoordinator.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Presentation
import CoordinatorKit
import Foundation
import Observation

/// Owns the flows of one window, and brings the window back to where it was.
@Observable
final class SceneCoordinator {
    var selectedTab: AppTab = .home
    let home: HomeCoordinator

    init(home: HomeCoordinator) {
        self.home = home
    }

    /// Where every flow in this window is now.
    var state: SceneState { SceneState(selectedTab: selectedTab, home: home.path) }

    /// The state in a form the system can store for this window.
    func encodedState() -> Data? {
        NavigationArchive.encode(state)
    }

    /// Returns to a stored state. Missing or unreadable data leaves the window on its first screen.
    func restore(from data: Data?) {
        guard let saved = NavigationArchive.decode(SceneState.self, from: data) else { return }
        selectedTab = saved.selectedTab
        home.path = saved.home
    }
}
