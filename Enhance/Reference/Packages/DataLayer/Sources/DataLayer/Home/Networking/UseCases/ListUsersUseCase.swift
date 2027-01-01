//
//  ListUsersUseCase.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import NetworkKit

/// Inject pagination per call. The router is independent of the user's current page.
public nonisolated struct ListUsersUseCase: RequestUseCase {
    public typealias Output = [UserResponse]

    public nonisolated struct Input: Sendable {
        let since: Int?
        let limit: Int

        init(since: Int? = nil, limit: Int = 30) {
            self.since = since
            self.limit = limit
        }
    }

    public let client: NetworkClient

    public init(client: NetworkClient = NetworkClient(interceptors: [APIInterceptor()])) {
        self.client = client
    }

    public func route(_ input: Input) -> APIRouter {
        .users(since: input.since, limit: input.limit)
    }
}
