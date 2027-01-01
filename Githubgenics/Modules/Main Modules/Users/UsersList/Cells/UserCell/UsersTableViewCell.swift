//
//  UsersSearchCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 14/01/2021.
//

import UIKit
import Kingfisher

class UsersTableViewCell: UITableViewCell {
    
    static let profileImageSize: CGSize = CGSize(width: 50, height: 50)
    @IBOutlet var userName: UILabel!
    @IBOutlet var userAvatar: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        userAvatar?.kf.cancelDownloadTask()
        userAvatar?.image = nil
    }

    func cellData(with model: UsersDataBase) {
        self.userName.text = model.userName
        guard let avatarURL = model.userAvatar else { return }
        let processor = DownsamplingImageProcessor(size: Self.profileImageSize)
        let scale = max(traitCollection.displayScale, 2.0)
        self.userAvatar.kf.setImage(
            with: URL(string: avatarURL),
            placeholder: nil,
            options: [.processor(processor), .scaleFactor(scale), .transition(.fade(0.3))]
        )
        userAvatar.contentMode = .scaleAspectFill
        userAvatar.layer.masksToBounds = false
        userAvatar.layer.cornerRadius = userAvatar.frame.height / 2
        userAvatar.clipsToBounds = true
    }
    
    func cellData(with model: User) {
        self.userName.text = model.userName.capitalized
        let avatarURL = model.userAvatar
        let processor = DownsamplingImageProcessor(size: Self.profileImageSize)
        let scale = max(traitCollection.displayScale, 2.0)
        self.userAvatar.kf.setImage(
            with: URL(string: avatarURL),
            placeholder: nil,
            options: [.processor(processor), .scaleFactor(scale), .transition(.fade(0.3))]
        )
        self.userAvatar.layer.cornerRadius = UsersTableViewCell.profileImageSize.width / 2.0
        userAvatar.contentMode = .scaleAspectFill
        userAvatar.layer.masksToBounds = false
        userAvatar.layer.cornerRadius = userAvatar.frame.height / 2
        userAvatar.clipsToBounds = true
        userName.layer.masksToBounds = false
        userName.layer.cornerRadius = userName.frame.height / 2
        userName.clipsToBounds = true
        accessoryType = .disclosureIndicator
    }
}
