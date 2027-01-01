//
//  LoadItemUseCase.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// Finds one item. A window can reopen on an item that is gone, so there may be none.
public nonisolated struct LoadItemUseCase: Sendable {
    public let repository: any ItemRepository

    public init(repository: any ItemRepository) {
        self.repository = repository
    }

    /// Loads the item with this id.
    public func execute(id: Item.ID) async -> Item? {
        await repository.items().first { $0.id == id }
    }
}
