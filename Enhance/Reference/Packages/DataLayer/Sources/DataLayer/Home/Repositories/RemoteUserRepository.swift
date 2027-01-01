//
//  RemoteUserRepository.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Foundation
import NetworkKit

public nonisolated struct RemoteUserRepository: UserRepository {
    public let listUsers: ListUsersUseCase

    public init(listUsers: ListUsersUseCase = ListUsersUseCase()) {
        self.listUsers = listUsers
    }

    public func users(after cursor: Int?, limit: Int) async throws -> [UserProfile] {
        do {
            return try await listUsers.execute(.init(since: cursor, limit: limit)).compactMap { user in
                guard let profile = user.profile, profile.scheme == "https" else { return nil }
                return UserProfile(id: user.id, login: user.login, profile: profile)
            }
        } catch NetworkError.rateLimited {
            throw UserListError.rateLimited
        }
    }
}
