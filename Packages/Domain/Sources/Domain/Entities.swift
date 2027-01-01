//
//  Entities.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation

/// Represents an OAuth access token returned by GitHub.
public struct AuthToken: Sendable, Equatable, Codable {
    public let accessToken: String
    public let tokenType: String

    /// Creates an authentication token.
    public init(accessToken: String, tokenType: String) {
        self.accessToken = accessToken
        self.tokenType = tokenType
    }
}

/// Represents a GitHub user in search results or profile references.
public struct GitHubUser: Sendable, Equatable, Hashable, Identifiable, Codable {
    public var id: String { login }
    public let login: String
    public let htmlURL: String
    public let avatarURL: String
    public let followingURL: String
    public let followersURL: String

    /// Creates a GitHub user entity.
    public init(
        login: String,
        htmlURL: String,
        avatarURL: String,
        followingURL: String = "",
        followersURL: String = ""
    ) {
        self.login = login
        self.htmlURL = htmlURL
        self.avatarURL = avatarURL
        self.followingURL = followingURL
        self.followersURL = followersURL
    }
}

/// Represents detailed profile information for a GitHub user.
public struct GitHubProfile: Sendable, Equatable, Codable {
    public let id: Int
    public let login: String
    public let name: String
    public let avatarURL: String
    public let bio: String
    public let location: String
    public let followers: Int
    public let following: Int

    /// Creates a GitHub profile entity.
    public init(
        id: Int,
        login: String,
        name: String,
        avatarURL: String,
        bio: String,
        location: String,
        followers: Int,
        following: Int
    ) {
        self.id = id
        self.login = login
        self.name = name
        self.avatarURL = avatarURL
        self.bio = bio
        self.location = location
        self.followers = followers
        self.following = following
    }
}

/// Represents a GitHub repository.
public struct GitHubRepository: Sendable, Equatable, Hashable, Identifiable, Codable {
    public var id: String { fullName }
    public let name: String
    public let fullName: String
    public let description: String?
    public let stars: Int
    public let language: String?
    public let htmlURL: String
    public let ownerLogin: String
    public let ownerAvatarURL: String

    /// Creates a GitHub repository entity.
    public init(
        name: String,
        fullName: String,
        description: String?,
        stars: Int,
        language: String?,
        htmlURL: String,
        ownerLogin: String,
        ownerAvatarURL: String
    ) {
        self.name = name
        self.fullName = fullName
        self.description = description
        self.stars = stars
        self.language = language
        self.htmlURL = htmlURL
        self.ownerLogin = ownerLogin
        self.ownerAvatarURL = ownerAvatarURL
    }
}

/// Represents a GitHub commit on a repository.
public struct GitHubCommit: Sendable, Equatable, Hashable, Identifiable, Codable {
    public var id: String { htmlURL }
    public let authorName: String
    public let message: String
    public let htmlURL: String
    public let authorAvatarURL: String

    /// Creates a GitHub commit entity.
    public init(authorName: String, message: String, htmlURL: String, authorAvatarURL: String) {
        self.authorName = authorName
        self.message = message
        self.htmlURL = htmlURL
        self.authorAvatarURL = authorAvatarURL
    }
}

/// Represents a GitHub issue returned by search.
public struct GitHubIssue: Sendable, Equatable, Hashable, Identifiable, Codable {
    public var id: String { url }
    public let title: String
    public let url: String
    public let state: String

    /// Creates a GitHub issue entity.
    public init(title: String, url: String, state: String) {
        self.title = title
        self.url = url
        self.state = state
    }
}

/// Represents a GitHub organization.
public struct GitHubOrganization: Sendable, Equatable, Hashable, Identifiable, Codable {
    public var id: String { login }
    public let login: String
    public let description: String?

    /// Creates a GitHub organization entity.
    public init(login: String, description: String?) {
        self.login = login
        self.description = description
    }
}

/// Represents a locally saved search keyword.
public struct SearchHistoryEntry: Sendable, Equatable, Hashable, Identifiable, Codable {
    public var id: String { keyword }
    public let keyword: String

    /// Creates a search history entry.
    public init(keyword: String) {
        self.keyword = keyword
    }
}

/// Represents the user's preferred appearance mode.
public enum AppThemeMode: String, Sendable, Equatable, Codable, CaseIterable {
    case system
    case light
    case dark
}
