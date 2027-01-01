//
//  CommitsCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/03/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import Kingfisher

class CommitsCell: UITableViewCell {

    @IBOutlet weak var authorAvatar: UIImageView!
    @IBOutlet weak var authorName: UILabel!
    @IBOutlet weak var message: UILabel!

    override func prepareForReuse() {
        super.prepareForReuse()
        authorAvatar?.kf.cancelDownloadTask()
        authorAvatar?.image = nil
    }

    func cellData(with model: Commit) {
        self.authorName?.text = model.authorName.capitalized
        self.message?.text = model.message
        let authorAvatarURL = model.authorAvatarURL
        let processor = DownsamplingImageProcessor(size: UsersTableViewCell.profileImageSize)
        let scale = max(traitCollection.displayScale, 2.0)
        self.authorAvatar.kf.setImage(
            with: URL(string: authorAvatarURL),
            placeholder: nil,
            options: [.processor(processor), .scaleFactor(scale), .transition(.fade(0.3))]
        )
        self.authorAvatar.layer.cornerRadius = UsersTableViewCell.profileImageSize.width / 2.0
        authorAvatar.contentMode = .scaleAspectFill
        authorAvatar.layer.masksToBounds = false
        authorAvatar.layer.cornerRadius = authorAvatar.frame.height / 2
        authorAvatar.clipsToBounds = true
    }

}
