//
//  DataBaseManger.swift
//  Githubgenics
//
//  Created by Ali Fayed on 30/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import CoreData

class DataBaseManger {

    static let shared = DataBaseManger()

    private lazy var fallbackContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "Githubgenics")
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        container.persistentStoreDescriptions = [description]
        container.loadPersistentStores { _, error in
            if let error {
                AppLogger.storage.error("Fallback Core Data store failed: \(error.localizedDescription, privacy: .public)")
            }
        }
        return container
    }()

    var context: NSManagedObjectContext {
        if let delegate = UIApplication.shared.delegate as? AppDelegate {
            return delegate.persistentContainer.viewContext
        }
        AppLogger.storage.warning("AppDelegate unavailable; using fallback in-memory Core Data context")
        return fallbackContainer.viewContext
    }

    @discardableResult
    func save(context targetContext: NSManagedObjectContext? = nil) -> Bool {
        let ctx = targetContext ?? context
        guard ctx.hasChanges else { return true }
        do {
            try ctx.save()
            return true
        } catch {
            AppLogger.storage.error("Core Data save failed: \(error.localizedDescription, privacy: .public)")
            ctx.rollback()
            return false
        }
    }

    func fetch<T: NSManagedObject>(returnType: T.Type, completion: @escaping ([T]) -> Void) {
        do {
            guard let result = try context.fetch(returnType.fetchRequest()) as? [T] else {
                completion([])
                return
            }
            completion(result)
        } catch {
            let typeName = String(describing: T.self)
            AppLogger.storage.error(
                "Core Data fetch failed for \(typeName, privacy: .public): \(error.localizedDescription, privacy: .public)"
            )
            completion([])
        }
    }

    func delete<T: NSManagedObject>(returnType: T.Type, delete: T) {
        context.delete(delete)
        _ = save(context: context)
    }
}
