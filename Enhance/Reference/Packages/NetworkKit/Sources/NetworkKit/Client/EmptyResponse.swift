//
//  EmptyResponse.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// Use as a use case's Output when the server answers with nothing worth reading.
public struct EmptyResponse: Decodable, Sendable, Equatable {
    /// Creates the empty answer.
    public init() {}
}
