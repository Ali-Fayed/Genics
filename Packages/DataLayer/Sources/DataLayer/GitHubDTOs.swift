//
//  GitHubDTOs.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Foundation

/// Server payload for GitHub OAuth token exchange.
public struct AccessTokenDTO: Decodable, Sendable {
    public let accessToken: String
    public let tokenType: String

    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case tokenType = "token_type"
    }

    /// Maps the server DTO to a Domain `AuthToken`.
    public func toDomain() -> AuthToken {
        AuthToken(accessToken: accessToken, tokenType: tokenType)
    }
}

/// Server payload for `/search/users`.
public struct UsersSearchResponseDTO: Decodable, Sendable {
    public let items: [UserDTO]
}

/// Server payload for a GitHub user.
public struct UserDTO: Decodable, Sendable {
    public let login: String
    public let htmlURL: String
    public let avatarURL: String
    public let followingURL: String
    public let followersURL: String

    enum CodingKeys: String, CodingKey {
        case login
        case htmlURL = "html_url"
        case avatarURL = "avatar_url"
        case followingURL = "following_url"
        case followersURL = "followers_url"
    }

    /// Maps the server DTO to a Domain `GitHubUser`.
    public func toDomain() -> GitHubUser {
        GitHubUser(
            login: login,
            htmlURL: htmlURL,
            avatarURL: avatarURL,
            followingURL: followingURL,
            followersURL: followersURL
        )
    }
}

/// Server payload for `/user` and `/users/{username}`.
public struct UserProfileDTO: Decodable, Sendable {
    public let id: Int
    public let login: String
    public let name: String?
    public let avatarURL: String?
    public let bio: String?
    public let location: String?
    public let followers: Int?
    public let following: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case login
        case name
        case avatarURL = "avatar_url"
        case bio
        case location
        case followers
        case following
    }

    /// Maps the server DTO to a Domain `GitHubProfile`.
    public func toDomain() -> GitHubProfile {
        GitHubProfile(
            id: id,
            login: login,
            name: name ?? "",
            avatarURL: avatarURL ?? "",
            bio: bio ?? "",
            location: location ?? "",
            followers: followers ?? 0,
            following: following ?? 0
        )
    }
}

/// Server payload for `/search/repositories`.
public struct RepositoriesSearchResponseDTO: Decodable, Sendable {
    public let items: [RepositoryDTO]
}

/// Server payload for a repository owner.
public struct RepositoryOwnerDTO: Decodable, Sendable {
    public let login: String
    public let avatarURL: String

    enum CodingKeys: String, CodingKey {
        case login
        case avatarURL = "avatar_url"
    }
}

/// Server payload for a GitHub repository.
public struct RepositoryDTO: Decodable, Sendable {
    public let name: String
    public let fullName: String
    public let description: String?
    public let stargazersCount: Int?
    public let language: String?
    public let htmlURL: String
    public let owner: RepositoryOwnerDTO

    enum CodingKeys: String, CodingKey {
        case name
        case fullName = "full_name"
        case description
        case stargazersCount = "stargazers_count"
        case language
        case htmlURL = "html_url"
        case owner
    }

    /// Maps the server DTO to a Domain `GitHubRepository`.
    public func toDomain() -> GitHubRepository {
        GitHubRepository(
            name: name,
            fullName: fullName,
            description: description,
            stars: stargazersCount ?? 0,
            language: language,
            htmlURL: htmlURL,
            ownerLogin: owner.login,
            ownerAvatarURL: owner.avatarURL
        )
    }
}

/// Server payload for a commit author inside a commit object.
public struct CommitAuthorDetailDTO: Decodable, Sendable {
    public let name: String
}

/// Server payload for nested commit details.
public struct CommitDetailDTO: Decodable, Sendable {
    public let message: String
    public let author: CommitAuthorDetailDTO
}

/// Server payload for top-level commit author account.
public struct CommitAuthorAccountDTO: Decodable, Sendable {
    public let avatarURL: String?

    enum CodingKeys: String, CodingKey {
        case avatarURL = "avatar_url"
    }
}

/// Server payload for a GitHub commit.
public struct CommitDTO: Decodable, Sendable {
    public let htmlURL: String
    public let commit: CommitDetailDTO
    public let author: CommitAuthorAccountDTO?

    enum CodingKeys: String, CodingKey {
        case htmlURL = "html_url"
        case commit
        case author
    }

    /// Maps the server DTO to a Domain `GitHubCommit`.
    public func toDomain() -> GitHubCommit {
        GitHubCommit(
            authorName: commit.author.name,
            message: commit.message,
            htmlURL: htmlURL,
            authorAvatarURL: author?.avatarURL ?? ""
        )
    }
}

/// Server payload for `/search/issues`.
public struct IssuesSearchResponseDTO: Decodable, Sendable {
    public let items: [IssueDTO]
}

/// Server payload for a GitHub issue.
public struct IssueDTO: Decodable, Sendable {
    public let title: String
    public let url: String
    public let state: String

    /// Maps the server DTO to a Domain `GitHubIssue`.
    public func toDomain() -> GitHubIssue {
        GitHubIssue(title: title, url: url, state: state)
    }
}

/// Server payload for a GitHub organization.
public struct OrganizationDTO: Decodable, Sendable {
    public let login: String
    public let description: String?

    /// Maps the server DTO to a Domain `GitHubOrganization`.
    public func toDomain() -> GitHubOrganization {
        GitHubOrganization(login: login, description: description)
    }
}
