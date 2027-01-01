//
//  HomeViewModelTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
@testable import Presentation
import Testing
@testable import Githubgenics

@Suite("Home")
struct HomeViewModelTests {
    private let repository = FakeItemRepository([Item(id: 1)])
    private let navigator = HomeNavigatorSpy()

    @Test("coming back to the screen doesn't load the items again")
    func loadsOnce() async {
        let viewModel = makeViewModel()
        #expect(viewModel.items == nil)
        await viewModel.load()
        await viewModel.load()
        #expect(viewModel.items == [Item(id: 1)])
        #expect(await repository.loadCount == 1)
    }

    @Test("taps are passed on to the coordinator")
    func passesTapsOn() {
        let viewModel = makeViewModel()
        viewModel.didTapItem(Item(id: 1))
        #expect(navigator.routes == [.item(id: 1)])
    }

    private func makeViewModel() -> HomeViewModel {
        HomeViewModel(loadItems: LoadItemsUseCase(repository: repository), navigator: navigator)
    }
}
