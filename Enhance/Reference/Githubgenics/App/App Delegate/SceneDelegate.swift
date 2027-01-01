//
//  SceneDelegate.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import AppResources
import UIKit

/// Hooks for one window. With several windows open, each has its own. SwiftUI creates the window, so never create one here.
final class SceneDelegate: NSObject, UIWindowSceneDelegate {
    /// The window is opening. Links and shortcuts that opened it are in the options.
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        SceneLog.opened()
    }

    /// The window can be used.
    func sceneDidBecomeActive(_ scene: UIScene) {
        SceneLog.active()
    }

    /// The window is about to be covered or closed. Hide private content here.
    func sceneWillResignActive(_ scene: UIScene) {
        SceneLog.inactive()
    }

    /// The window is no longer visible. Save unfinished work here.
    func sceneDidEnterBackground(_ scene: UIScene) {
        SceneLog.background()
    }
}
