//
//  AppRoutes.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Foundation

/// Navigation routes for the Home tab flow.
public enum HomeRoute: Hashable, Codable, Sendable {
    case users(initialQuery: String?)
    case repositories(initialQuery: String?)
    case issues(initialQuery: String?)
    case githubWeb
    case publicProfile(GitHubUser)
    case commits(repoFullName: String)
}

/// Navigation routes for the Profile tab flow.
public enum ProfileRoute: Hashable, Codable, Sendable {
    case privateRepositories
    case privateStarred
    case privateOrganizations
    case publicRepositories(username: String)
    case publicStarred(username: String)
    case publicOrganizations(username: String)
    case commits(repoFullName: String)
    case settings
}

/// Navigation routes for the Bookmarks tab flow.
public enum BookmarksRoute: Hashable, Codable, Sendable {
    case commits(repoFullName: String)
}
