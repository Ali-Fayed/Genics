//
//  HomeFactory.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Presentation

/// Builds the Home module's view models with everything they need.
struct HomeFactory {
    let repository: any ItemRepository
    let userRepository: any UserRepository

    /// The live example uses the same factory as the offline screens.
    func makeUsers() -> UsersViewModel {
        UsersViewModel(repository: userRepository)
    }

    /// The first screen.
    func makeHome(navigator: any HomeNavigating) -> HomeViewModel {
        HomeViewModel(loadItems: LoadItemsUseCase(repository: repository), navigator: navigator)
    }

    /// The screen for one item.
    func makeItemDetail(id: Item.ID) -> ItemDetailViewModel {
        ItemDetailViewModel(id: id, loadItem: LoadItemUseCase(repository: repository))
    }
}
