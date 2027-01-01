//
//  LoadItemsUseCaseTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
import Testing
@testable import Githubgenics

@Suite("Loading the list")
struct LoadItemsUseCaseTests {
    @Test("items keep the repository's order")
    func keepsOrder() async {
        let items = [Item(id: 2), Item(id: 1)]
        #expect(await LoadItemsUseCase(repository: FakeItemRepository(items)).execute() == items)
    }
}
