//
//  GitRequestRouterTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Testing
@testable import Githubgenics

struct GitRequestRouterTests {

    @Test("OAuth token exchange builds POST request with JSON body and Accept header")
    func oauthAccessTokenRequest() throws {
        let request = try GitRequestRouter.gitAccessToken("sample-oauth-code").asURLRequest()
        #expect(request.httpMethod == "POST")
        #expect(request.url?.scheme == "https")
        #expect(request.url?.host == "github.com")
        #expect(request.url?.path == "/login/oauth/access_token")
        #expect(request.value(forHTTPHeaderField: "Accept") == "application/json")

        let bodyData = try #require(request.httpBody)
        let json = try #require(JSONSerialization.jsonObject(with: bodyData) as? [String: String])
        #expect(json["code"] == "sample-oauth-code")
        #expect(json["client_id"] != nil)
        #expect(json["client_secret"] != nil)
    }

    @Test("Authenticated user endpoint builds GET /user request")
    func authenticatedUserRequest() throws {
        let request = try GitRequestRouter.gitAuthenticatedUser.asURLRequest()
        #expect(request.httpMethod == "GET")
        #expect(request.url?.absoluteString == "https://api.github.com/user")
    }

    @Test("Authenticated user repositories, starred, and orgs build expected GET requests")
    func authenticatedUserCollectionRequests() throws {
        let repos = try GitRequestRouter.gitAuthenticatedUserRepositories.asURLRequest()
        #expect(repos.httpMethod == "GET")
        #expect(repos.url?.path == "/user/repos")
        #expect(queryItems(from: repos)["per_page"] == "30")

        let starred = try GitRequestRouter.gitAuthenticatedUserStarred.asURLRequest()
        #expect(starred.httpMethod == "GET")
        #expect(starred.url?.path == "/user/starred")
        #expect(queryItems(from: starred)["per_page"] == "30")

        let orgs = try GitRequestRouter.gitAuthenticatedUserOrgs.asURLRequest()
        #expect(orgs.httpMethod == "GET")
        #expect(orgs.url?.path == "/user/orgs")
        #expect(queryItems(from: orgs)["per_page"] == "30")
    }

    @Test("Search users endpoint builds paginated sorted GET /search/users request")
    func searchUsersRequest() throws {
        let request = try GitRequestRouter.gitSearchUsers(2, "swift").asURLRequest()
        let items = queryItems(from: request)
        #expect(request.httpMethod == "GET")
        #expect(request.url?.host == "api.github.com")
        #expect(request.url?.path == "/search/users")
        #expect(items["per_page"] == "30")
        #expect(items["sort"] == "repositories")
        #expect(items["order"] == "desc")
        #expect(items["page"] == "2")
        #expect(items["q"] == "swift")
    }

    @Test("Search repositories endpoint builds paginated star-sorted GET /search/repositories request")
    func searchRepositoriesRequest() throws {
        let request = try GitRequestRouter.gitPublicRepositories(1, "language:Swift").asURLRequest()
        let items = queryItems(from: request)
        #expect(request.httpMethod == "GET")
        #expect(request.url?.path == "/search/repositories")
        #expect(items["per_page"] == "30")
        #expect(items["sort"] == "stars")
        #expect(items["order"] == "desc")
        #expect(items["page"] == "1")
        #expect(items["q"] == "language:Swift")
    }

    @Test("Search issues endpoint builds paginated reactions-sorted GET /search/issues request")
    func searchIssuesRequest() throws {
        let request = try GitRequestRouter.gitSearchIssues(3, "crash").asURLRequest()
        let items = queryItems(from: request)
        #expect(request.httpMethod == "GET")
        #expect(request.url?.path == "/search/issues")
        #expect(items["per_page"] == "30")
        #expect(items["sort"] == "reactions")
        #expect(items["order"] == "desc")
        #expect(items["page"] == "3")
        #expect(items["q"] == "crash")
    }

    @Test("Public user profile, repos, starred, orgs, and commits build expected paths and query params")
    func publicUserAndCommitsRequests() throws {
        let userInfo = try GitRequestRouter.gitPublicUserInfo("octocat").asURLRequest()
        #expect(userInfo.url?.absoluteString == "https://api.github.com/users/octocat")

        let publicRepos = try GitRequestRouter.gitPublicUsersRepositories(2, "octocat").asURLRequest()
        #expect(publicRepos.url?.path == "/users/octocat/repos")
        #expect(queryItems(from: publicRepos)["per_page"] == "30")
        #expect(queryItems(from: publicRepos)["page"] == "2")

        let publicStarred = try GitRequestRouter.gitPublicUsersStarred(4, "octocat").asURLRequest()
        #expect(publicStarred.url?.path == "/users/octocat/starred")
        #expect(queryItems(from: publicStarred)["per_page"] == "30")
        #expect(queryItems(from: publicStarred)["page"] == "4")

        let publicOrgs = try GitRequestRouter.gitPublicUsersOrgs("octocat").asURLRequest()
        #expect(publicOrgs.url?.absoluteString == "https://api.github.com/users/octocat/orgs")

        let commits = try GitRequestRouter.gitRepositoriesCommits(1, "octocat/Hello-World").asURLRequest()
        #expect(commits.url?.path == "/repos/octocat/Hello-World/commits")
        #expect(queryItems(from: commits)["per_page"] == "30")
        #expect(queryItems(from: commits)["page"] == "1")
    }

    @Test("Users list, organizations, search commits, followers, following, and project repo build expected requests")
    func remainingRouterEndpoints() throws {
        let usersList = try GitRequestRouter.gitUsersList(2).asURLRequest()
        #expect(usersList.url?.path == "/users")
        #expect(queryItems(from: usersList)["page"] == "2")

        let orgs = try GitRequestRouter.gitListOrgs(25, 100).asURLRequest()
        #expect(orgs.url?.path == "/organizations")
        #expect(queryItems(from: orgs)["per_page"] == "25")
        #expect(queryItems(from: orgs)["since"] == "100")

        let searchCommits = try GitRequestRouter.gitSearchCommits(1, "fix").asURLRequest()
        #expect(searchCommits.url?.path == "/search/commits")
        #expect(queryItems(from: searchCommits)["sort"] == "author-date")
        #expect(queryItems(from: searchCommits)["q"] == "fix")

        let followers = try GitRequestRouter.gitPublicUserFollowers("octocat").asURLRequest()
        #expect(followers.url?.path == "/users/octocat/followers")
        #expect(queryItems(from: followers)["per_page"] == "30")

        let following = try GitRequestRouter.gitPublicUserFollowing("octocat").asURLRequest()
        #expect(following.url?.path == "/users/octocat/following")
        #expect(queryItems(from: following)["per_page"] == "30")

        let projectRepo = try GitRequestRouter.gitProjectRepo.asURLRequest()
        #expect(projectRepo.url?.absoluteString == "https://api.github.com/repos/Ali-Fayed/Githubgenics")
    }

    private func queryItems(from request: URLRequest) -> [String: String] {
        guard
            let url = request.url,
            let components = URLComponents(url: url, resolvingAgainstBaseURL: false),
            let items = components.queryItems
        else {
            return [:]
        }
        return Dictionary(uniqueKeysWithValues: items.compactMap { item in
            guard let value = item.value else { return nil }
            return (item.name, value)
        })
    }
}
