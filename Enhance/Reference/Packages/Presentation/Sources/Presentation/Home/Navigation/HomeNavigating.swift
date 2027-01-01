//
//  HomeNavigating.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain

/// Where the Home screens can ask to go. How a screen opens is the coordinator's decision.
public protocol HomeNavigating: AnyObject {
    func showUsers()
    /// Opens one item.
    func showItem(id: Item.ID)
}
