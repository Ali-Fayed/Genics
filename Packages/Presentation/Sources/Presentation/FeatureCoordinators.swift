//
//  FeatureCoordinators.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import CoordinatorKit
import Domain
import Observation

/// Coordinates navigation within the Home tab.
@MainActor
@Observable
public final class HomeFlowCoordinator: Coordinator {
    public var path: [HomeRoute] = []

    /// Creates a Home flow coordinator.
    public init() {}

    /// Opens the Users list screen with an optional prefilled query.
    public func showUsers(query: String? = nil) {
        push(.users(initialQuery: query))
    }

    /// Opens the Repositories list screen with an optional prefilled query.
    public func showRepositories(query: String? = nil) {
        push(.repositories(initialQuery: query))
    }

    /// Opens the Issues list screen with an optional prefilled query.
    public func showIssues(query: String? = nil) {
        push(.issues(initialQuery: query))
    }

    /// Opens the embedded GitHub web view.
    public func showGitHubWeb() {
        push(.githubWeb)
    }

    /// Opens a public user profile.
    public func showPublicProfile(_ user: GitHubUser) {
        push(.publicProfile(user))
    }

    /// Opens commits for a repository.
    public func showCommits(repoFullName: String) {
        push(.commits(repoFullName: repoFullName))
    }
}

/// Coordinates navigation within the Profile tab.
@MainActor
@Observable
public final class ProfileFlowCoordinator: Coordinator {
    public var path: [ProfileRoute] = []

    /// Creates a Profile flow coordinator.
    public init() {}

    /// Opens Settings.
    public func showSettings() {
        push(.settings)
    }

    /// Opens commits for a repository.
    public func showCommits(repoFullName: String) {
        push(.commits(repoFullName: repoFullName))
    }
}
