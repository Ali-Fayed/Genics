//
//  NavigationArchive.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Turns navigation into data the system can store for a window, and back.
public enum NavigationArchive {
    /// The state as data.
    public static func encode(_ state: some Encodable) -> Data? {
        try? JSONEncoder().encode(state)
    }

    /// The state stored in the data. Nil when it is missing or unreadable.
    public static func decode<State: Decodable>(_ type: State.Type, from data: Data?) -> State? {
        data.flatMap { try? JSONDecoder().decode(type, from: $0) }
    }
}
