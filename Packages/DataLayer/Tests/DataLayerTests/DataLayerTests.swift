//
//  DataLayerTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import DataLayer
import Domain
import Foundation
import Testing

struct DataLayerTests {

    @Test("DTOs map GitHub API JSON payloads cleanly to Domain entities")
    func dtoToDomainMapping() throws {
        let profileJSON = Data(#"{"id":7,"login":"octocat","name":null,"avatar_url":"https://a/1","bio":null,"location":"SF","followers":10,"following":5}"#.utf8)
        let profile = try JSONDecoder().decode(UserProfileDTO.self, from: profileJSON).toDomain()
        #expect(profile.id == 7)
        #expect(profile.login == "octocat")
        #expect(profile.name.isEmpty)
        #expect(profile.followers == 10)

        let commitJSON = Data(#"{"html_url":"https://github.com/o/r/commit/1","commit":{"message":"Hi","author":{"name":"Ali"}},"author":null}"#.utf8)
        let commit = try JSONDecoder().decode(CommitDTO.self, from: commitJSON).toDomain()
        #expect(commit.authorName == "Ali")
        #expect(commit.authorAvatarURL.isEmpty)
    }

    @Test("UserDefaultsSettingsRepository persists and reads dark mode under legacy key")
    func settingsPersistence() throws {
        let suiteName = "comm.product.Genics.DataLayerTests.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let repo = UserDefaultsSettingsRepository(defaults: defaults)
        #expect(!repo.isDarkModeEnabled())
        repo.setDarkModeEnabled(true)
        #expect(repo.isDarkModeEnabled())
        #expect(defaults.bool(forKey: "mySwitch"))
    }
}
