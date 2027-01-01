//
//  ItemRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// Where items come from. The Domain layer doesn't know if that is a server, a database or memory.
public nonisolated protocol ItemRepository: Sendable {
    /// Every item, in the order to show them.
    func items() async -> [Item]
}
