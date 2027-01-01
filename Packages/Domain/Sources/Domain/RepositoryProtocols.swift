//
//  RepositoryProtocols.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Provides OAuth session storage and token exchange.
public protocol AuthRepositoryProtocol: Sendable {
    /// Returns the currently stored access token, if any.
    func currentToken() -> String?
    /// Exchanges an OAuth authorization code for an access token and persists it.
    func exchangeCode(_ code: String) async throws -> AuthToken
    /// Clears the local token and revokes it on the server when possible.
    func signOut() async
}

/// Fetches GitHub users, repositories, commits, issues, profiles, and organizations.
public protocol GitHubRepositoryProtocol: Sendable {
    /// Searches GitHub users for a query and page number.
    func searchUsers(query: String, page: Int) async throws -> [GitHubUser]
    /// Searches GitHub repositories for a query and page number.
    func searchRepositories(query: String, page: Int) async throws -> [GitHubRepository]
    /// Searches GitHub issues for a query and page number.
    func searchIssues(query: String, page: Int) async throws -> [GitHubIssue]
    /// Fetches commits for a repository full name (`owner/repo`).
    func fetchCommits(repoFullName: String, page: Int) async throws -> [GitHubCommit]
    /// Fetches the authenticated user's profile.
    func fetchAuthenticatedProfile() async throws -> GitHubProfile
    /// Fetches a public user's profile by login.
    func fetchPublicProfile(username: String) async throws -> GitHubProfile
    /// Fetches the authenticated user's repositories.
    func fetchAuthenticatedRepositories() async throws -> [GitHubRepository]
    /// Fetches the authenticated user's starred repositories.
    func fetchAuthenticatedStarred() async throws -> [GitHubRepository]
    /// Fetches the authenticated user's organizations.
    func fetchAuthenticatedOrganizations() async throws -> [GitHubOrganization]
    /// Fetches a public user's repositories.
    func fetchPublicRepositories(username: String, page: Int) async throws -> [GitHubRepository]
    /// Fetches a public user's starred repositories.
    func fetchPublicStarred(username: String, page: Int) async throws -> [GitHubRepository]
    /// Fetches a public user's organizations.
    func fetchPublicOrganizations(username: String) async throws -> [GitHubOrganization]
}

/// Persists and queries locally bookmarked users and repositories.
public protocol BookmarksRepositoryProtocol: Sendable {
    /// Fetches all bookmarked users.
    func fetchUsers() async throws -> [GitHubUser]
    /// Fetches all bookmarked repositories.
    func fetchRepositories() async throws -> [GitHubRepository]
    /// Searches bookmarked users and repositories by name.
    func search(query: String) async throws -> (users: [GitHubUser], repositories: [GitHubRepository])
    /// Saves a user bookmark.
    func saveUser(_ user: GitHubUser) async throws
    /// Saves a repository bookmark.
    func saveRepository(_ repository: GitHubRepository) async throws
    /// Deletes a bookmarked user by login.
    func deleteUser(login: String) async throws
    /// Deletes a bookmarked repository by full name.
    func deleteRepository(fullName: String) async throws
    /// Removes all saved bookmarks.
    func clearAll() async throws
}

/// Persists and queries search history and recently selected users.
public protocol SearchHistoryRepositoryProtocol: Sendable {
    /// Fetches all saved search keywords.
    func fetchKeywords() async throws -> [SearchHistoryEntry]
    /// Fetches recently tapped users from search.
    func fetchLastSearchedUsers() async throws -> [GitHubUser]
    /// Saves a search keyword.
    func saveKeyword(_ keyword: String) async throws
    /// Saves a recently tapped user.
    func saveLastSearchedUser(_ user: GitHubUser) async throws
    /// Deletes a saved keyword.
    func deleteKeyword(_ keyword: String) async throws
    /// Clears all search history and last-searched users.
    func clearAll() async throws
}

/// Persists user appearance and app preferences.
public protocol SettingsRepositoryProtocol: Sendable {
    /// Returns whether dark mode is enabled.
    func isDarkModeEnabled() -> Bool
    /// Saves the dark mode preference.
    func setDarkModeEnabled(_ enabled: Bool)
}

/// Triggers haptic feedback for user interactions.
public protocol HapticsProviding: Sendable {
    /// Fires a light selection haptic.
    func light()
    /// Fires a medium selection haptic.
    func medium()
    /// Fires a heavy selection haptic.
    func heavy()
}
