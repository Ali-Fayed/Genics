//
//  Item.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

/// One entry in the Home list. Replace it with what your app is about.
public nonisolated struct Item: Identifiable, Equatable, Sendable {
    public let id: Int

    public init(id: Int) {
        self.id = id
    }
}
