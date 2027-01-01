//
//  Coordinator.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Observation

/// Owns the screens pushed in one flow. Views and view models ask a coordinator to move; they never navigate themselves.
@MainActor
public protocol Coordinator: AnyObject, Observable {
    associatedtype Route: Hashable & Codable

    /// Screens on top of the flow's first screen, in order.
    var path: [Route] { get set }
}

extension Coordinator {
    /// Opens a screen, unless it is already the one on top.
    public func push(_ route: Route) {
        guard path.last != route else { return }
        path.append(route)
    }

    /// Goes back one screen. Does nothing on the first screen.
    public func pop() {
        _ = path.popLast()
    }

    /// Goes back to the flow's first screen.
    public func popToRoot() {
        path.removeAll()
    }
}
