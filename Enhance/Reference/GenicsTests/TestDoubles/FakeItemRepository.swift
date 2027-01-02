//
//  FakeItemRepository.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

@testable import Domain
@testable import Genics

/// Returns the items it was given, and counts how often they were asked for.
actor FakeItemRepository: ItemRepository {
    private(set) var loadCount = 0
    private let stored: [Item]

    init(_ stored: [Item] = []) {
        self.stored = stored
    }

    func items() async -> [Item] {
        loadCount += 1
        return stored
    }
}
