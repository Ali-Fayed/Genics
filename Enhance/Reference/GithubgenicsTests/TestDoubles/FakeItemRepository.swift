//
//  FakeItemRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

@testable import Domain
@testable import Githubgenics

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
