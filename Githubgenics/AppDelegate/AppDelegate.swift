//
//  AppDelegate.swift
//  Githubgenics
//
//  Created by Ali Fayed on 22/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import UIKit
import CoreData
import Alamofire
import IQKeyboardManagerSwift

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    lazy var window: UIWindow? = UIWindow(frame: UIScreen.main.bounds)

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        AppLogger.app.debug("Application finished launching")
        GitNetworkMonitor.shared.startMonitoring()
        GitNetwrokReachability.shared.startNetworkMonitoring()
        IQKeyboardManager.shared.isEnabled = true
        IQKeyboardManager.shared.resignOnTouchOutside = true
        window?.overrideUserInterfaceStyle = .dark
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

//    private func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<Element: Hashable>) {
//        // Called when the user discards a scene session.
//        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
//        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
//    }

    // MARK: - Core Data stack
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "Githubgenics")
        container.loadPersistentStores(completionHandler: { (_, error) in
            if let error = error as NSError? {
                AppLogger.storage.fault(
                    "Failed to load persistent store: \(error.domain, privacy: .public) code \(error.code, privacy: .public)"
                )
                let fallback = NSPersistentStoreDescription()
                fallback.type = NSInMemoryStoreType
                container.persistentStoreDescriptions = [fallback]
                container.loadPersistentStores { _, fallbackError in
                    if let fallbackError = fallbackError as NSError? {
                        let domain = fallbackError.domain
                        let code = fallbackError.code
                        AppLogger.storage.fault(
                            "In-memory store fallback failed: \(domain, privacy: .public) code \(code, privacy: .public)"
                        )
                    }
                }
            }
        })
        return container
    }()

    // MARK: - Core Data Saving support

    func saveContext() {
        let context = persistentContainer.viewContext
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nserror = error as NSError
                AppLogger.storage.error(
                    "Failed to save Core Data context: \(nserror.domain, privacy: .public) code \(nserror.code, privacy: .public)"
                )
                context.rollback()
            }
        }
    }

}
