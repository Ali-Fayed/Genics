//
//  CoreDataStorageTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import CoreData
import Foundation
import Testing
@testable import Githubgenics

struct CoreDataStorageTests {

    private static let managedObjectModel: NSManagedObjectModel = {
        let bundle = Bundle(for: AppDelegate.self)
        guard
            let modelURL = bundle.url(forResource: "Githubgenics", withExtension: "momd"),
            let model = NSManagedObjectModel(contentsOf: modelURL)
        else {
            fatalError("Failed to load Githubgenics Core Data model in tests")
        }
        return model
    }()

    private func makeInMemoryContainer() throws -> NSPersistentContainer {
        let container = NSPersistentContainer(name: "Githubgenics", managedObjectModel: Self.managedObjectModel)
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        container.persistentStoreDescriptions = [description]

        var loadError: Error?
        container.loadPersistentStores { _, error in
            loadError = error
        }
        if let loadError {
            throw loadError
        }
        return container
    }

    @Test("Core Data model contains all four persisted entities with expected names")
    func coreDataSchemaHasAllEntities() throws {
        let container = try makeInMemoryContainer()
        let entityNames = Set(container.managedObjectModel.entitiesByName.keys)
        #expect(entityNames.contains(Entities.usersEntity))
        #expect(entityNames.contains(Entities.repositoryEntity))
        #expect(entityNames.contains(Entities.searchHistoryEntity))
        #expect(entityNames.contains(Entities.lastSearchEntity))
    }

    @Test("SavedUsers and SavedRepositories support insert, case-insensitive search, and delete")
    func bookmarksPersistenceLifecycle() throws {
        let container = try makeInMemoryContainer()
        let context = container.viewContext

        let savedUser = UsersDataBase(context: context)
        savedUser.userName = "octocat"
        savedUser.userURL = "https://github.com/octocat"
        savedUser.userAvatar = "https://avatars.githubusercontent.com/u/583231?v=4"

        let savedRepo = SavedRepositories(context: context)
        savedRepo.repoName = "Githubgenics"
        savedRepo.repoUserFullName = "Ali-Fayed/Githubgenics"
        savedRepo.repoDescription = "iOS GitHub Client"
        savedRepo.repoProgrammingLanguage = "Swift"
        savedRepo.repoStars = 99
        savedRepo.repoURL = "https://github.com/Ali-Fayed/Githubgenics"

        try context.save()

        let userSearch: NSFetchRequest<UsersDataBase> = UsersDataBase.fetchRequest()
        userSearch.predicate = NSPredicate(format: "userName CONTAINS[cd] %@", "OCTO")
        let matchedUsers = try context.fetch(userSearch)
        #expect(matchedUsers.count == 1)
        #expect(matchedUsers[0].userName == "octocat")

        let repoSearch: NSFetchRequest<SavedRepositories> = SavedRepositories.fetchRequest()
        repoSearch.predicate = NSPredicate(format: "repoName CONTAINS[cd] %@", "genics")
        let matchedRepos = try context.fetch(repoSearch)
        #expect(matchedRepos.count == 1)
        #expect(matchedRepos[0].repoStars == 99)

        context.delete(matchedUsers[0])
        context.delete(matchedRepos[0])
        try context.save()

        #expect(try context.fetch(UsersDataBase.fetchRequest()).isEmpty)
        #expect(try context.fetch(SavedRepositories.fetchRequest()).isEmpty)
    }

    @Test("SearchHistory and LastSearch support insert, fetch, and clear")
    func searchHistoryAndLastSearchLifecycle() throws {
        let container = try makeInMemoryContainer()
        let context = container.viewContext

        let history = SearchHistory(context: context)
        history.keyword = "swiftui"

        let lastSearch = LastSearch(context: context)
        lastSearch.userName = "apple"
        lastSearch.userURL = "https://github.com/apple"
        lastSearch.userAvatar = "https://avatars.githubusercontent.com/u/10639145?v=4"

        try context.save()

        let fetchedHistory = try context.fetch(SearchHistory.fetchRequest())
        #expect(fetchedHistory.count == 1)
        #expect(fetchedHistory[0].keyword == "swiftui")

        let fetchedLastSearch = try context.fetch(LastSearch.fetchRequest())
        #expect(fetchedLastSearch.count == 1)
        #expect(fetchedLastSearch[0].userName == "apple")

        context.delete(fetchedHistory[0])
        context.delete(fetchedLastSearch[0])
        try context.save()

        #expect(try context.fetch(SearchHistory.fetchRequest()).isEmpty)
        #expect(try context.fetch(LastSearch.fetchRequest()).isEmpty)
    }
}
