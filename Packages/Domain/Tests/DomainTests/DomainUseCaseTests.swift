//
//  DomainUseCaseTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Testing

private final class StubGitHubRepository: GitHubRepositoryProtocol, @unchecked Sendable {
    var lastUserQuery: String?
    var lastUserPage: Int?
    var lastRepoQuery: String?
    var lastIssueQuery: String?
    var lastCommitRepo: String?

    func searchUsers(query: String, page: Int) async throws -> [GitHubUser] {
        lastUserQuery = query
        lastUserPage = page
        return [GitHubUser(login: "octocat", htmlURL: "https://github.com/octocat", avatarURL: "")]
    }

    func searchRepositories(query: String, page: Int) async throws -> [GitHubRepository] {
        lastRepoQuery = query
        return []
    }

    func searchIssues(query: String, page: Int) async throws -> [GitHubIssue] {
        lastIssueQuery = query
        return []
    }

    func fetchCommits(repoFullName: String, page: Int) async throws -> [GitHubCommit] {
        lastCommitRepo = repoFullName
        return []
    }

    func fetchAuthenticatedProfile() async throws -> GitHubProfile {
        GitHubProfile(id: 1, login: "me", name: "Me", avatarURL: "", bio: "", location: "", followers: 0, following: 0)
    }

    func fetchPublicProfile(username: String) async throws -> GitHubProfile {
        GitHubProfile(id: 2, login: username, name: username, avatarURL: "", bio: "", location: "", followers: 0, following: 0)
    }

    func fetchAuthenticatedRepositories() async throws -> [GitHubRepository] { [] }
    func fetchAuthenticatedStarred() async throws -> [GitHubRepository] { [] }
    func fetchAuthenticatedOrganizations() async throws -> [GitHubOrganization] { [] }
    func fetchPublicRepositories(username: String, page: Int) async throws -> [GitHubRepository] { [] }
    func fetchPublicStarred(username: String, page: Int) async throws -> [GitHubRepository] { [] }
    func fetchPublicOrganizations(username: String) async throws -> [GitHubOrganization] { [] }
}

private final class StubAuthRepository: AuthRepositoryProtocol, @unchecked Sendable {
    var token: String?
    var didSignOut = false

    func currentToken() -> String? { token }
    func exchangeCode(_ code: String) async throws -> AuthToken { AuthToken(accessToken: code, tokenType: "bearer") }
    func signOut() async {
        didSignOut = true
        token = nil
    }
}

struct DomainUseCaseTests {

    @Test("SearchUsersUseCase defaults empty query to 'a' and clamps page to at least 1")
    func searchUsersDefaults() async throws {
        let stub = StubGitHubRepository()
        let useCase = SearchUsersUseCase(repository: stub)
        let users = try await useCase.execute(query: "   ", page: 0)
        #expect(users.count == 1)
        #expect(stub.lastUserQuery == "a")
        #expect(stub.lastUserPage == 1)
    }

    @Test("SearchRepositoriesUseCase defaults empty query to 'language:Swift'")
    func searchRepositoriesDefault() async throws {
        let stub = StubGitHubRepository()
        let useCase = SearchRepositoriesUseCase(repository: stub)
        _ = try await useCase.execute(query: "", page: 1)
        #expect(stub.lastRepoQuery == "language:Swift")
    }

    @Test("FetchCommitsUseCase returns empty array for blank repository name without calling repository")
    func fetchCommitsRejectsBlankName() async throws {
        let stub = StubGitHubRepository()
        let useCase = FetchCommitsUseCase(repository: stub)
        let commits = try await useCase.execute(repoFullName: "  ", page: 1)
        #expect(commits.isEmpty)
        #expect(stub.lastCommitRepo == nil)
    }

    @Test("ManageAuthSessionUseCase reflects token presence and signs out cleanly")
    func authSessionLifecycle() async {
        let stub = StubAuthRepository()
        stub.token = "abc"
        let useCase = ManageAuthSessionUseCase(repository: stub)
        #expect(useCase.isSignedIn)
        await useCase.signOut()
        #expect(!useCase.isSignedIn)
        #expect(stub.didSignOut)
    }
}
