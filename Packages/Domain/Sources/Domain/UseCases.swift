//
//  UseCases.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Searches GitHub users with a default query fallback.
public struct SearchUsersUseCase: Sendable {
    private let repository: any GitHubRepositoryProtocol

    /// Creates a user search use case.
    public init(repository: any GitHubRepositoryProtocol) {
        self.repository = repository
    }

    /// Executes a user search, defaulting empty queries to `"a"`.
    public func execute(query: String, page: Int) async throws -> [GitHubUser] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return try await repository.searchUsers(query: trimmed.isEmpty ? "a" : trimmed, page: max(1, page))
    }
}

/// Searches GitHub repositories with a default Swift query fallback.
public struct SearchRepositoriesUseCase: Sendable {
    private let repository: any GitHubRepositoryProtocol

    /// Creates a repository search use case.
    public init(repository: any GitHubRepositoryProtocol) {
        self.repository = repository
    }

    /// Executes a repository search, defaulting empty queries to `"language:Swift"`.
    public func execute(query: String, page: Int) async throws -> [GitHubRepository] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let effectiveQuery = trimmed.isEmpty ? "language:Swift" : trimmed
        return try await repository.searchRepositories(query: effectiveQuery, page: max(1, page))
    }
}

/// Searches GitHub issues with a default query fallback.
public struct SearchIssuesUseCase: Sendable {
    private let repository: any GitHubRepositoryProtocol

    /// Creates an issue search use case.
    public init(repository: any GitHubRepositoryProtocol) {
        self.repository = repository
    }

    /// Executes an issue search, defaulting empty queries to `"a"`.
    public func execute(query: String, page: Int) async throws -> [GitHubIssue] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return try await repository.searchIssues(query: trimmed.isEmpty ? "a" : trimmed, page: max(1, page))
    }
}

/// Fetches paginated commits for a repository.
public struct FetchCommitsUseCase: Sendable {
    private let repository: any GitHubRepositoryProtocol

    /// Creates a commit-fetching use case.
    public init(repository: any GitHubRepositoryProtocol) {
        self.repository = repository
    }

    /// Fetches commits for the given repository full name.
    public func execute(repoFullName: String, page: Int) async throws -> [GitHubCommit] {
        guard !repoFullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return []
        }
        return try await repository.fetchCommits(repoFullName: repoFullName, page: max(1, page))
    }
}

/// Manages authentication state and sign-out.
public struct ManageAuthSessionUseCase: Sendable {
    private let repository: any AuthRepositoryProtocol

    /// Creates an auth session use case.
    public init(repository: any AuthRepositoryProtocol) {
        self.repository = repository
    }

    /// Returns whether a user token is currently stored.
    public var isSignedIn: Bool {
        repository.currentToken() != nil
    }

    /// Signs out locally and revokes on the server.
    public func signOut() async {
        await repository.signOut()
    }
}
