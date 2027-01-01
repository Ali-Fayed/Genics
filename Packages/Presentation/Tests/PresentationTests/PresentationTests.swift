//
//  PresentationTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Domain
import Foundation
import Presentation
import Testing

private struct StubFailure: Error, LocalizedError {
    var errorDescription: String? { "Network failed" }
}

private final class MockGitHubRepository: GitHubRepositoryProtocol, @unchecked Sendable {
    var shouldFail = false

    func searchUsers(query: String, page: Int) async throws -> [GitHubUser] {
        if shouldFail { throw StubFailure() }
        return [GitHubUser(login: "user-\(page)", htmlURL: "https://github.com/user-\(page)", avatarURL: "")]
    }

    func searchRepositories(query: String, page: Int) async throws -> [GitHubRepository] {
        if shouldFail { throw StubFailure() }
        return [
            GitHubRepository(
                name: "Genics",
                fullName: "Ali-Fayed/Githubgenics",
                description: nil,
                stars: 10,
                language: "Swift",
                htmlURL: "https://github.com/Ali-Fayed/Githubgenics",
                ownerLogin: "Ali-Fayed",
                ownerAvatarURL: ""
            )
        ]
    }

    func searchIssues(query: String, page: Int) async throws -> [GitHubIssue] { [] }
    func fetchCommits(repoFullName: String, page: Int) async throws -> [GitHubCommit] { [] }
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

private final class InMemorySettings: SettingsRepositoryProtocol, @unchecked Sendable {
    var dark = false
    func isDarkModeEnabled() -> Bool { dark }
    func setDarkModeEnabled(_ enabled: Bool) { dark = enabled }
}

private final class InMemoryAuth: AuthRepositoryProtocol, @unchecked Sendable {
    var token: String? = "token"
    func currentToken() -> String? { token }
    func exchangeCode(_ code: String) async throws -> AuthToken { AuthToken(accessToken: code, tokenType: "bearer") }
    func signOut() async { token = nil }
}

struct PresentationTests {

    @Test("HomeFlowCoordinator pushes and pops routes cleanly")
    @MainActor
    func coordinatorNavigation() {
        let coordinator = HomeFlowCoordinator()
        coordinator.showUsers(query: "swift")
        coordinator.showGitHubWeb()
        #expect(coordinator.path.count == 2)
        coordinator.pop()
        #expect(coordinator.path == [.users(initialQuery: "swift")])
        coordinator.popToRoot()
        #expect(coordinator.path.isEmpty)
    }

    @Test("UsersFeatureViewModel loads initial page, paginates, and surfaces errors")
    @MainActor
    func usersViewModelStates() async {
        let repo = MockGitHubRepository()
        let viewModel = UsersFeatureViewModel(searchUsers: SearchUsersUseCase(repository: repo))
        await viewModel.loadInitial()
        #expect(viewModel.users.map(\.login) == ["user-1"])
        #expect(viewModel.errorMessage == nil)

        await viewModel.loadNextPage()
        #expect(viewModel.users.map(\.login) == ["user-1", "user-2"])

        repo.shouldFail = true
        await viewModel.loadInitial()
        #expect(viewModel.errorMessage == "Network failed")
    }

    @Test("SettingsFeatureViewModel toggles dark mode and signs out")
    @MainActor
    func settingsViewModel() async {
        let settings = InMemorySettings()
        let auth = InMemoryAuth()
        let viewModel = SettingsFeatureViewModel(
            settingsRepository: settings,
            authSession: ManageAuthSessionUseCase(repository: auth)
        )
        #expect(!viewModel.isDarkMode)
        #expect(viewModel.isSignedIn)

        viewModel.setDarkMode(true)
        #expect(viewModel.isDarkMode)
        #expect(settings.dark)

        await viewModel.signOut()
        #expect(!viewModel.isSignedIn)
    }
}
