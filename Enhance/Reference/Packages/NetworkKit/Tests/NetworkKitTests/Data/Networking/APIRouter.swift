//
//  APIRouter.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import NetworkKit

/// Own the URL, HTTP method, path, query, headers and body for each endpoint here.
nonisolated enum APIRouter: Route {
    case users(since: Int? = nil, limit: Int = 30)
    case user(login: String)

    func request() throws -> RequestBuilder {
        guard let baseURL = URL(string: "https://api.example.test") else { throw NetworkError.invalidURL }
        let users = RequestBuilder(baseURL: baseURL, method: .get)
            .path("users")
            .header("Accept", "application/json")
            .header("User-Agent", "AppSetupWizard-iOS")
        switch self {
        case .users(let since, let limit):
            return users
                .query("per_page", min(max(limit, 1), 100))
                .query("since", since)
        case .user(let login):
            return users.path(login)
        }
    }
}
