//
//  CustomViews.swift
//  Githubgenics
//
//  Created by Ali Fayed on 16/10/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

extension UIApplication {
    var activeRootViewController: UIViewController? {
        let scenes = connectedScenes.compactMap { $0 as? UIWindowScene }
        let activeScene = scenes.first { $0.activationState == .foregroundActive } ?? scenes.first
        return activeScene?.windows.first(where: \.isKeyWindow)?.rootViewController
            ?? activeScene?.windows.first?.rootViewController
    }
}

class CustomViews {
    static let shared = CustomViews()
    func showAlert(message: String, title: String) {
        let rootViewController = UIApplication.shared.activeRootViewController
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let action = UIAlertAction(title: "OK", style: .default) {_ in
            rootViewController?.dismiss(animated: true, completion: nil)
        }
        alert.addAction(action)
        rootViewController?.present(alert, animated: true, completion: nil)
    }
}
