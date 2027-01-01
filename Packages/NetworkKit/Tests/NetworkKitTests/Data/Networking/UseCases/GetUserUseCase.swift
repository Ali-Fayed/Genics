//
//  GetUserUseCase.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import NetworkKit

/// Resolve a single user by login.
nonisolated struct GetUserUseCase: RequestUseCase {
    typealias Output = UserResponse
    let client: NetworkClient

    init(client: NetworkClient = NetworkClient(interceptors: [APIInterceptor()])) {
        self.client = client
    }

    func route(_ login: String) -> APIRouter {
        .user(login: login)
    }
}
