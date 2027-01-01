//
//  ItemDetailViewModel.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Observation

/// Loads the item shown on the second screen.
@Observable
public final class ItemDetailViewModel {
    /// What the screen shows.
    public enum State: Equatable {
        case loading
        case loaded(Item)
        case missing
    }

    public private(set) var state = State.loading
    private let id: Item.ID
    private let loadItem: LoadItemUseCase

    public init(id: Item.ID, loadItem: LoadItemUseCase) {
        self.id = id
        self.loadItem = loadItem
    }

    /// Loads the item once.
    public func load() async {
        guard state == .loading else { return }
        state = await loadItem.execute(id: id).map(State.loaded) ?? .missing
    }
}
