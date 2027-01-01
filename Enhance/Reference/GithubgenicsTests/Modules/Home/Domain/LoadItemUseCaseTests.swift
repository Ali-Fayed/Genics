//
//  LoadItemUseCaseTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
import Testing
@testable import Githubgenics

@Suite("Loading one item")
struct LoadItemUseCaseTests {
    private let useCase = LoadItemUseCase(repository: FakeItemRepository([Item(id: 1), Item(id: 2)]))

    @Test("finds the item with the id")
    func findsItem() async {
        #expect(await useCase.execute(id: 2) == Item(id: 2))
    }

    @Test("an unknown id finds nothing")
    func findsNothing() async {
        #expect(await useCase.execute(id: 9) == nil)
    }
}
