//
//  UserProfile.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

public nonisolated struct UserProfile: Identifiable, Sendable {
    public let id: Int
    public let login: String
    public let profile: URL

    public init(id: Int, login: String, profile: URL) {
        self.id = id
        self.login = login
        self.profile = profile
    }
}

public nonisolated enum UserListError: Error {
    case rateLimited
}
