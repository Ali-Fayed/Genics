//
//  GitHubModelDecodingTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Testing
@testable import Githubgenics

struct GitHubModelDecodingTests {

    @Test("AccessToken decodes GitHub OAuth JSON payload")
    func decodeAccessToken() throws {
        let json = Data(#"{"access_token":"gho_sample_token","token_type":"bearer"}"#.utf8)
        let token = try JSONDecoder().decode(AccessToken.self, from: json)
        #expect(token.accessToken == "gho_sample_token")
        #expect(token.tokenType == "bearer")
    }

    @Test("AccessToken fails to decode when required fields are missing")
    func decodeAccessTokenFailure() {
        let json = Data(#"{"error":"bad_verification_code"}"#.utf8)
        #expect(throws: DecodingError.self) {
            _ = try JSONDecoder().decode(AccessToken.self, from: json)
        }
    }

    @Test("Users decodes search users response and handles empty items list")
    func decodeUsersResponse() throws {
        let json = Data("""
        {
          "total_count": 1,
          "items": [
            {
              "login": "octocat",
              "html_url": "https://github.com/octocat",
              "avatar_url": "https://avatars.githubusercontent.com/u/583231?v=4",
              "following_url": "https://api.github.com/users/octocat/following{/other_user}",
              "followers_url": "https://api.github.com/users/octocat/followers"
            }
          ]
        }
        """.utf8)

        let users = try JSONDecoder().decode(Users.self, from: json)
        #expect(users.items.count == 1)
        #expect(users.items[0].userName == "octocat")
        #expect(users.items[0].userURL == "https://github.com/octocat")
        #expect(users.items[0].userAvatar == "https://avatars.githubusercontent.com/u/583231?v=4")

        let emptyJSON = Data(#"{"items":[]}"#.utf8)
        let emptyUsers = try JSONDecoder().decode(Users.self, from: emptyJSON)
        #expect(emptyUsers.items.isEmpty)
    }

    @Test("Repositories decodes search response with optional null fields")
    func decodeRepositoriesResponse() throws {
        let json = Data("""
        {
          "items": [
            {
              "name": "Githubgenics",
              "full_name": "Ali-Fayed/Githubgenics",
              "description": "iOS GitHub client",
              "stargazers_count": 42,
              "language": "Swift",
              "html_url": "https://github.com/Ali-Fayed/Githubgenics",
              "owner": {
                "login": "Ali-Fayed",
                "avatar_url": "https://avatars.githubusercontent.com/u/1?v=4"
              }
            },
            {
              "name": "EmptyMeta",
              "full_name": "octocat/EmptyMeta",
              "description": null,
              "stargazers_count": null,
              "language": null,
              "html_url": "https://github.com/octocat/EmptyMeta",
              "owner": {
                "login": "octocat",
                "avatar_url": "https://avatars.githubusercontent.com/u/2?v=4"
              }
            }
          ]
        }
        """.utf8)

        let response = try JSONDecoder().decode(Repositories.self, from: json)
        #expect(response.items.count == 2)
        #expect(response.items[0].repositoryName == "Githubgenics")
        #expect(response.items[0].repoFullName == "Ali-Fayed/Githubgenics")
        #expect(response.items[0].repositoryStars == 42)
        #expect(response.items[0].repositoryLanguage == "Swift")
        #expect(response.items[0].repoOwnerName == "Ali-Fayed")
        #expect(response.items[1].repositoryDescription == nil)
        #expect(response.items[1].repositoryLanguage == nil)
        #expect(response.items[1].repositoryStars == nil)
    }

    @Test("Commit decodes repository commits array response")
    func decodeCommitsResponse() throws {
        let json = Data("""
        [
          {
            "html_url": "https://github.com/octocat/Hello-World/commit/abc123",
            "commit": {
              "message": "Initial commit",
              "author": {
                "name": "The Octocat"
              }
            },
            "author": {
              "avatar_url": "https://avatars.githubusercontent.com/u/583231?v=4"
            }
          }
        ]
        """.utf8)

        let commits = try JSONDecoder().decode([Commit].self, from: json)
        #expect(commits.count == 1)
        #expect(commits[0].authorName == "The Octocat")
        #expect(commits[0].message == "Initial commit")
        #expect(commits[0].commitURL == "https://github.com/octocat/Hello-World/commit/abc123")
        #expect(commits[0].authorAvatarURL == "https://avatars.githubusercontent.com/u/583231?v=4")
    }

    @Test("Issues decodes search issues response and empty list")
    func decodeIssuesResponse() throws {
        let json = Data("""
        {
          "items": [
            {
              "title": "Fix layout on iPad",
              "url": "https://api.github.com/repos/Ali-Fayed/Githubgenics/issues/1",
              "state": "open"
            }
          ]
        }
        """.utf8)

        let issues = try JSONDecoder().decode(Issues.self, from: json)
        #expect(issues.items.count == 1)
        #expect(issues.items[0].issueTitle == "Fix layout on iPad")
        #expect(issues.items[0].issueState == "open")

        let emptyIssues = try JSONDecoder().decode(Issues.self, from: Data(#"{"items":[]}"#.utf8))
        #expect(emptyIssues.items.isEmpty)
    }

    @Test("Orgs decodes organization list and empty list")
    func decodeOrgsResponse() throws {
        let json = Data("""
        [
          {
            "login": "github",
            "description": "How people build software."
          }
        ]
        """.utf8)

        let orgs = try JSONDecoder().decode([Orgs].self, from: json)
        #expect(orgs.count == 1)
        #expect(orgs[0].orgName == "github")
        #expect(orgs[0].orgDescription == "How people build software.")

        let emptyOrgs = try JSONDecoder().decode([Orgs].self, from: Data("[]".utf8))
        #expect(emptyOrgs.isEmpty)
    }

    @Test("Malformed JSON fails decoding cleanly without crashing")
    func malformedJSONFailsCleanly() {
        let invalidData = Data("not-valid-json".utf8)
        #expect(throws: DecodingError.self) {
            _ = try JSONDecoder().decode(Users.self, from: invalidData)
        }
        #expect(throws: DecodingError.self) {
            _ = try JSONDecoder().decode([Repository].self, from: invalidData)
        }
    }

    @Test("PrivateUser keys map to expected GitHub profile JSON fields")
    func privateUserKeys() {
        #expect(PrivateUser.userName.description == "name")
        #expect(PrivateUser.userAvatar.description == "avatar_url")
        #expect(PrivateUser.userFollowers.description == "followers")
        #expect(PrivateUser.userFollowing.description == "following")
        #expect(PrivateUser.userBio.description == "bio")
        #expect(PrivateUser.userLoginName.description == "login")
        #expect(PrivateUser.userLocation.description == "location")
        #expect(PrivateUser.userID.description == "id")
    }
}
