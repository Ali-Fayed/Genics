//
//  HomeRoute.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Domain

/// Screens the Home flow can push. Codable, so a window can reopen where it was.
public nonisolated enum HomeRoute: Hashable, Codable, Sendable {
    case item(id: Item.ID)
    case users
}
