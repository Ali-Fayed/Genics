//
//  ProfileViewModel.swift
//  Githubgenics
//
//  Created by Ali Fayed on 08/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import CoreData
import DataLayer
import UIKit

class ProfileViewModel {
    var profileTableData = [ProfileTableData]()
    var userRepository = [Repository]()
    var selectedRepository: Repository?
    var passedUser: User?
    var router = ProfileCordinator()
    var context: NSManagedObjectContext { DataBaseManger.shared.context }
    var isLoggedIn: Bool {
        if TokenManager.shared.fetchAccessToken() != nil {
            return true
        }
        return false
    }

    var numberOfProfileElementCells: Int {
        return  profileTableData.count
    }
    func getProfileViewModel( at indexPath: IndexPath ) -> ProfileTableData {
        return profileTableData[indexPath.row]
    }
    func pushToPrivateDestnationVC(indexPath: IndexPath, navigationController: UINavigationController) {
        if indexPath.row == 0 {
            router.pushTo(destination: .privateRepos, navigationController: navigationController, passedUser: nil)
        } else if indexPath.row == 1 {
            router.pushTo(destination: .privateStarred, navigationController: navigationController, passedUser: nil)
        } else if indexPath.row == 2 {
            router.pushTo(destination: .privateOrgs, navigationController: navigationController, passedUser: nil)
        }
    }

    func pushToPublicDestnationVC(indexPath: IndexPath, navigationController: UINavigationController) {
        if indexPath.row == 0 {
            router.pushTo(destination: .publicRepos, navigationController: navigationController, passedUser: passedUser)
        } else if indexPath.row == 1 {
            router.pushTo(destination: .publicStarred, navigationController: navigationController, passedUser: passedUser)
        } else if indexPath.row == 2 {
            router.pushTo(destination: .publicOrgs, navigationController: navigationController, passedUser: passedUser)
        }
    }

    func userProfileData(requestData: GitRequestRouter, views: ProfileHeaderViews) {
        NetworkingManger.shared.performRequest(dataModel: UserProfileDTO.self, requestData: requestData) { result in
            switch result {
            case .success(let dto):
                let profile = dto.toDomain()
                views.userName.text = profile.name
                views.userAvatar.kf.setImage(
                    with: URL(string: profile.avatarURL),
                    placeholder: nil,
                    options: [.transition(.fade(0.7))],
                    progressBlock: nil
                )
                views.userAvatar.layer.masksToBounds = false
                views.userAvatar.layer.cornerRadius = views.userAvatar.frame.height / 2
                views.userAvatar.clipsToBounds = true
                views.userFollowData.text = "followers:  \(profile.followers)  .  following:  \(profile.following)"
                views.userBio.text = profile.bio
                views.userLoginName.text = profile.login
                views.userLocation.text = profile.location
                views.tableView.isHidden = false
            case .failure(let error):
                CustomViews.shared.showAlert(message: error.localizedDescription, title: "AuthenticationError")
            }
        }
        profileTableData.append(ProfileTableData(cellHeader: "\(Titles.repositoriesViewTitle)", image: "Repositories"))
        profileTableData.append(ProfileTableData(cellHeader: "\(Titles.starredViewTitle)", image: "Startted"))
        profileTableData.append(ProfileTableData(cellHeader: "\(Titles.organizationsViewTitle)", image: "Organizations"))
    }

        func loggedInStatus(tableView: UITableView, conditionLabel: UILabel) {
        if isLoggedIn {
            conditionLabel.isHidden = true
        } else {
            tableView.isHidden = true
            conditionLabel.isHidden = false
        }
    }

    func saveUserToBookmarks() {
        // save user to database bookmarks view
        let users = UsersDataBase(context: context)
        users.userName = self.passedUser?.userName
        users.userAvatar = self.passedUser?.userAvatar
        users.userURL = self.passedUser?.userURL
        DataBaseManger.shared.save(context: self.context)
    }

}

struct ProfileTableData {
    let cellHeader: String
    let image: String
}

struct ProfileHeaderViews {
    let userName: UILabel
    let userAvatar: UIImageView
    let userFollowData: UILabel
    let userBio: UILabel
    let userLoginName: UILabel
    let userLocation: UILabel
    let tableView: UITableView
}
