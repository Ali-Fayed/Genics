//
//  ItemDetailViewModelTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
@testable import Presentation
import Testing
@testable import Githubgenics

@Suite("Second screen")
struct ItemDetailViewModelTests {
    private let repository = FakeItemRepository([Item(id: 1)])

    @Test("shows the item it was opened with")
    func showsItem() async {
        let viewModel = makeViewModel(id: 1)
        #expect(viewModel.state == .loading)
        await viewModel.load()
        await viewModel.load()
        #expect(viewModel.state == .loaded(Item(id: 1)))
        #expect(await repository.loadCount == 1)
    }

    @Test("says so when the item is gone")
    func showsMissing() async {
        let viewModel = makeViewModel(id: 9)
        await viewModel.load()
        #expect(viewModel.state == .missing)
    }

    private func makeViewModel(id: Item.ID) -> ItemDetailViewModel {
        ItemDetailViewModel(id: id, loadItem: LoadItemUseCase(repository: repository))
    }
}
