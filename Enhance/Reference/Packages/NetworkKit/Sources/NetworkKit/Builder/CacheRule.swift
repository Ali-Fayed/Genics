//
//  CacheRule.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// Where an answer may come from.
public enum CacheRule: Sendable {
    /// Follow the server's caching headers.
    case standard
    /// Always ask the server.
    case reload
    /// Use any saved answer, even an old one, and ask the server only when there is none.
    case preferSaved
    /// Never use the network.
    case onlySaved

    var policy: URLRequest.CachePolicy {
        switch self {
        case .standard: .useProtocolCachePolicy
        case .reload: .reloadIgnoringLocalCacheData
        case .preferSaved: .returnCacheDataElseLoad
        case .onlySaved: .returnCacheDataDontLoad
        }
    }
}
