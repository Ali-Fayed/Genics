//
//  SceneState.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Presentation

/// Where one window is, in a form the system can store. Add a property for each new flow.
nonisolated struct SceneState: Codable, Equatable, Sendable {
    var selectedTab: AppTab
    var home: [HomeRoute]
}
