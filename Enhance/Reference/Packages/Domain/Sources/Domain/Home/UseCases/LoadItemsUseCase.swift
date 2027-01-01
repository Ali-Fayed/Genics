//
//  LoadItemsUseCase.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// Returns the items for the Home list.
public nonisolated struct LoadItemsUseCase: Sendable {
    public let repository: any ItemRepository

    public init(repository: any ItemRepository) {
        self.repository = repository
    }

    /// Loads every item.
    public func execute() async -> [Item] {
        await repository.items()
    }
}
