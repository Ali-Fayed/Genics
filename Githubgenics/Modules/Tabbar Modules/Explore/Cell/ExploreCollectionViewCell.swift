//
//  ExploreCollectionViewCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 21/03/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Kingfisher
import UIKit

class ExploreCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var repoHeader: UIImageView!
    @IBOutlet weak var repoOwnerImage: UIImageView!
    @IBOutlet weak var repoOwnerName: UILabel!
    @IBOutlet weak var repoName: UILabel!
    @IBOutlet weak var repoDescription: UILabel!
    @IBOutlet weak var repoStartsNumber: UILabel!
    @IBOutlet weak var repoLanguage: UILabel!
    @IBOutlet weak var bookmarkBTN: UIButton!

    private lazy var blurredEffectView: UIVisualEffectView = {
        let view = UIVisualEffectView(effect: UIBlurEffect(style: .systemChromeMaterial))
        view.isUserInteractionEnabled = false
        return view
    }()

    @IBAction func didTapBookmark(_ sender: UIButton) {
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        bookmarkBTN?.layer.cornerRadius = 20
        ensureBlurViewInstalled()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        if let repoHeader {
            blurredEffectView.frame = repoHeader.bounds
        }
        if let repoOwnerImage {
            repoOwnerImage.layer.cornerRadius = repoOwnerImage.frame.height / 2
        }
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        repoOwnerImage?.kf.cancelDownloadTask()
        repoHeader?.kf.cancelDownloadTask()
        repoOwnerImage?.image = nil
        repoHeader?.image = nil
    }

    private func ensureBlurViewInstalled() {
        guard blurredEffectView.superview == nil else { return }
        if let repoHeader {
            blurredEffectView.frame = repoHeader.bounds
            contentView.insertSubview(blurredEffectView, aboveSubview: repoHeader)
        } else {
            contentView.addSubview(blurredEffectView)
        }
    }

    func cellData(with model: Repository) {
        ensureBlurViewInstalled()
        self.repoName?.text = model.repositoryName
        self.repoDescription?.text = model.repositoryDescription
        self.repoStartsNumber?.text = String(model.repositoryStars ?? 0)
        self.repoLanguage?.text = model.repositoryLanguage
        self.repoOwnerName?.text = model.repoOwnerName
        let scale = max(traitCollection.displayScale, 2.0)
        if let avatarURL = URL(string: model.repoOwnerAvatarURL) {
            let ownerProcessor = DownsamplingImageProcessor(size: UsersTableViewCell.profileImageSize)
            self.repoOwnerImage?.kf.setImage(
                with: avatarURL,
                placeholder: nil,
                options: [.processor(ownerProcessor), .scaleFactor(scale), .transition(.fade(0.3))]
            )
            let headerSize = repoHeader?.bounds.size ?? CGSize(width: 420, height: 220)
            let headerProcessor = DownsamplingImageProcessor(size: headerSize.width > 0 ? headerSize : CGSize(width: 420, height: 220))
            self.repoHeader?.kf.setImage(
                with: avatarURL,
                placeholder: nil,
                options: [.processor(headerProcessor), .scaleFactor(scale), .transition(.fade(0.3))]
            )
        }
        repoOwnerImage?.contentMode = .scaleAspectFill
        repoOwnerImage?.layer.masksToBounds = false
        repoOwnerImage?.layer.cornerRadius = (repoOwnerImage?.frame.height ?? UsersTableViewCell.profileImageSize.height) / 2
        repoOwnerImage?.clipsToBounds = true
        if let repoHeader {
            blurredEffectView.frame = repoHeader.bounds
        }
    }
}
