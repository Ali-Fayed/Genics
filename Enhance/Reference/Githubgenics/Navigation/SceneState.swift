//
//  SceneState.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Presentation

/// Where one window is, in a form the system can store. Add a property for each new flow.
nonisolated struct SceneState: Codable, Equatable, Sendable {
    var selectedTab: AppTab
    var home: [HomeRoute]
}
