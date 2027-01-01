//
//  SVC Header.swift
//  Githubgenics
//
//  Created by Ali Fayed on 10/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import SwiftyJSON

class HeaderView: UIViewController {

    @IBOutlet weak var userAvatar: UIImageView!
    @IBOutlet weak var userID: UILabel!

    override func viewDidLoad() {
        super.viewDidLoad()
        NetworkingManger.shared.afSession.request(GitRequestRouter.gitAuthenticatedUser).responseJSON { [weak self] (response) in
            guard let self else { return }
            switch response.result {
            case .success(let responseJSON):
                let recievedJson = JSON(responseJSON)
                self.userID.text = "ID:  " + recievedJson["\(PrivateUser.userID)"].stringValue
                let avatar = recievedJson["\(PrivateUser.userAvatar)"].stringValue
                self.userAvatar.kf.setImage(
                    with: URL(string: avatar),
                    placeholder: nil,
                    options: [.transition(.fade(0.7))],
                    progressBlock: nil
                )
                self.userAvatar.layer.masksToBounds = false
                self.userAvatar.layer.cornerRadius = self.userAvatar.frame.height/2
                self.userAvatar.clipsToBounds = true
            case .failure(let error):
                AppLogger.network.error("Failed to load authenticated user header: \(error.localizedDescription, privacy: .public)")
            }
        }
    }
}
