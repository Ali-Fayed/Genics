//
//  NetworkObserver.swift
//  Genics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// Hears about every try, for logs and speed measurements.
public protocol NetworkObserver: Sendable {
    /// Called after each try, including the ones that are repeated.
    func didFinish(_ event: NetworkEvent)
}
