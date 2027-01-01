//
//  HomeNavigatorSpy.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

@testable import Domain
@testable import DataLayer
@testable import Presentation
@testable import Genics

/// Records where the Home screens asked to go.
final class HomeNavigatorSpy: HomeNavigating {
    private(set) var routes: [HomeRoute] = []

    func showUsers() { routes.append(.users) }
    func showItem(id: Item.ID) { routes.append(.item(id: id)) }
}
