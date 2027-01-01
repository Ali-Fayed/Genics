//
//  SceneDelegate.swift
//  Githubgenics
//
//  Created by Ali Fayed on 22/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    private var privacyCoverView: UIVisualEffectView?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let _ = (scene as? UIWindowScene) else { return }
    }

    func sceneDidDisconnect(_ scene: UIScene) {}

    func sceneDidBecomeActive(_ scene: UIScene) {
        privacyCoverView?.removeFromSuperview()
        privacyCoverView = nil
    }

    func sceneWillResignActive(_ scene: UIScene) {
        guard TokenManager.shared.fetchAccessToken() != nil, let window else { return }
        if privacyCoverView == nil {
            let cover = UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterial))
            cover.frame = window.bounds
            cover.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            window.addSubview(cover)
            privacyCoverView = cover
        }
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        privacyCoverView?.removeFromSuperview()
        privacyCoverView = nil
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        (UIApplication.shared.delegate as? AppDelegate)?.saveContext()
    }
}
