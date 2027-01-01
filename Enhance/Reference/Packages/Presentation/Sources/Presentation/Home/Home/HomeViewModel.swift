//
//  HomeViewModel.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Observation

/// Loads the Home list, and passes taps on to the coordinator.
@Observable
public final class HomeViewModel {
    /// Nil until the items have loaded.
    public private(set) var items: [Item]?
    private let loadItems: LoadItemsUseCase
    private let navigator: any HomeNavigating

    public init(loadItems: LoadItemsUseCase, navigator: any HomeNavigating) {
        self.loadItems = loadItems
        self.navigator = navigator
    }

    /// Loads the items once. Coming back to the screen doesn't load them again.
    public func load() async {
        guard items == nil else { return }
        items = await loadItems.execute()
    }

    public func didTapUsers() { navigator.showUsers() }

    /// Opens the item the user tapped.
    public func didTapItem(_ item: Item) {
        navigator.showItem(id: item.id)
    }
}
