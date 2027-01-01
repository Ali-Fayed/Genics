//
//  SampleItemRepositoryTests.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

@testable import Domain
@testable import DataLayer
import Testing
@testable import Genics

@Suite("Example items")
struct SampleItemRepositoryTests {
    @Test("every example has its own id")
    func uniqueIds() async {
        let ids = await SampleItemRepository().items().map(\.id)
        #expect(!ids.isEmpty)
        #expect(Set(ids).count == ids.count)
    }
}
