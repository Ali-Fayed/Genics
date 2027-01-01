//
//  HomeCoordinator.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import CoordinatorKit
import Observation

/// Owns navigation in the Home flow.
@Observable
public final class HomeCoordinator: Coordinator, HomeNavigating {
    public var path: [HomeRoute] = []

    public init(path: [HomeRoute] = []) {
        self.path = path
    }

    public func showUsers() { push(.users) }

    public func showItem(id: Item.ID) {
        push(.item(id: id))
    }
}
