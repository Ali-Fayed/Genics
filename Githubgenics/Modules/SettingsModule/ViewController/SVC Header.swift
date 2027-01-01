//
//  SVC Header.swift
//  Githubgenics
//
//  Created by Ali Fayed on 10/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import DataLayer
import UIKit

class HeaderView: UIViewController {

    @IBOutlet weak var userAvatar: UIImageView!
    @IBOutlet weak var userID: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        NetworkingManger.shared.performRequest(
            dataModel: UserProfileDTO.self,
            requestData: GitRequestRouter.gitAuthenticatedUser
        ) { [weak self] result in
            guard let self else { return }
            switch result {
            case .success(let dto):
                let profile = dto.toDomain()
                self.userID.text = "ID:  \(profile.id)"
                self.userAvatar.kf.setImage(
                    with: URL(string: profile.avatarURL),
                    placeholder: nil,
                    options: [.transition(.fade(0.7))],
                    progressBlock: nil
                )
                self.userAvatar.layer.masksToBounds = false
                self.userAvatar.layer.cornerRadius = self.userAvatar.frame.height / 2
                self.userAvatar.clipsToBounds = true
            case .failure(let error):
                AppLogger.network.error("Failed to load authenticated user header: \(error.localizedDescription, privacy: .public)")
            }
        }
    }
}
