//
//  AppCordinator.swift
//  Githubgenics
//
//  Created by Ali Fayed on 03/10/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import Foundation

protocol Storyboarded {
    static func instaintiate(on storyboard: AppStoryboards) -> Self
}
enum AppStoryboards: String {
    case mainView = "Main"
    case loginView = "LoginView"
    case tabBarView = "TabBarViews"
    case commitsView = "CommitsView"
    case settingsView = "Settings"
    case usersView = "Users"
    case reposView = "ReposView"
    case issuesView = "Issues"
    case publicProfileView = "PublicProfileView"
    case reposSB = "Repos"
    case starredSB = "Starred"
    case orgsSB = "Orgs"
}

extension Storyboarded where Self: UIViewController {
    static func instaintiate(on storyboard: AppStoryboards) -> Self {
        let vcID = String(describing: self)
        let storyBoard = UIStoryboard(name: storyboard.rawValue, bundle: nil)
        guard let controller = storyBoard.instantiateViewController(identifier: vcID) as? Self else {
            AppLogger.interface.error(
                "Failed to instantiate \(vcID, privacy: .public) from storyboard \(storyboard.rawValue, privacy: .public)"
            )
            return Self()
        }
        return controller
    }
}
extension UIViewController: Storyboarded {}
