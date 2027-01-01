//
//  SampleItemRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain

/// Example items, so the app has something to show. Replace it with a repository that loads real ones.
public nonisolated struct SampleItemRepository: ItemRepository {
    public init() {}

    public func items() async -> [Item] {
        (1...3).map(Item.init(id:))
    }
}
