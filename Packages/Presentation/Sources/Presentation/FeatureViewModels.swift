//
//  FeatureViewModels.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Foundation
import Observation

/// Observable view model for searching and paginating GitHub users.
@MainActor
@Observable
public final class UsersFeatureViewModel {
    public private(set) var users: [GitHubUser] = []
    public private(set) var isLoading = false
    public private(set) var errorMessage: String?
    public var query: String

    private let searchUsers: SearchUsersUseCase
    private var currentPage = 1

    /// Creates a users view model with its search use case.
    public init(searchUsers: SearchUsersUseCase, initialQuery: String = "") {
        self.searchUsers = searchUsers
        self.query = initialQuery
    }

    /// Loads the first page of users for the current query.
    public func loadInitial() async {
        currentPage = 1
        isLoading = true
        errorMessage = nil
        do {
            users = try await searchUsers.execute(query: query, page: currentPage)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    /// Appends the next page of users.
    public func loadNextPage() async {
        guard !isLoading else { return }
        isLoading = true
        let nextPage = currentPage + 1
        do {
            let more = try await searchUsers.execute(query: query, page: nextPage)
            if !more.isEmpty {
                users.append(contentsOf: more)
                currentPage = nextPage
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}

/// Observable view model for searching and paginating GitHub repositories.
@MainActor
@Observable
public final class RepositoriesFeatureViewModel {
    public private(set) var repositories: [GitHubRepository] = []
    public private(set) var isLoading = false
    public private(set) var errorMessage: String?
    public var query: String

    private let searchRepositories: SearchRepositoriesUseCase
    private var currentPage = 1

    /// Creates a repositories view model with its search use case.
    public init(searchRepositories: SearchRepositoriesUseCase, initialQuery: String = "") {
        self.searchRepositories = searchRepositories
        self.query = initialQuery
    }

    /// Loads the first page of repositories for the current query.
    public func loadInitial() async {
        currentPage = 1
        isLoading = true
        errorMessage = nil
        do {
            repositories = try await searchRepositories.execute(query: query, page: currentPage)
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }
}

/// Observable view model for app settings and authentication state.
@MainActor
@Observable
public final class SettingsFeatureViewModel {
    public private(set) var isDarkMode: Bool
    public private(set) var isSignedIn: Bool

    private let settingsRepository: any SettingsRepositoryProtocol
    private let authSession: ManageAuthSessionUseCase

    /// Creates a settings view model with injected dependencies.
    public init(
        settingsRepository: any SettingsRepositoryProtocol,
        authSession: ManageAuthSessionUseCase
    ) {
        self.settingsRepository = settingsRepository
        self.authSession = authSession
        self.isDarkMode = settingsRepository.isDarkModeEnabled()
        self.isSignedIn = authSession.isSignedIn
    }

    /// Updates the dark mode preference.
    public func setDarkMode(_ enabled: Bool) {
        isDarkMode = enabled
        settingsRepository.setDarkModeEnabled(enabled)
    }

    /// Signs out the current user.
    public func signOut() async {
        await authSession.signOut()
        isSignedIn = authSession.isSignedIn
    }
}
