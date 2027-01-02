//
//  RequestOptions.swift
//  Genics
//
//  Created by Ali Fayed on 02/01/2027.
//  Copyright © 2027 Genics. All rights reserved.
//

import Foundation

/// Choices for one request that aren't part of the HTTP message.
struct RequestOptions: Sendable {
    var retryPolicy: RetryPolicy?
    var isAuthenticated = true
}
