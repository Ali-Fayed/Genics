//
//  ReposTableViewCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 25/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import CoreData
import DesignSystem
import UIKit
import Kingfisher

class ReposTableViewCell: UITableViewCell {

    @IBOutlet weak var userRepoLangaugeImage: UIImageView!
    @IBOutlet weak var userRepoName: UILabel!
    @IBOutlet weak var userRepoDescription: UILabel!
    @IBOutlet weak var userRepoStars: UILabel!
    @IBOutlet weak var userRepoLangauge: UILabel!

    var context: NSManagedObjectContext { DataBaseManger.shared.context }
    weak var delegate: DetailViewCellDelegate?
    var defaults = UserDefaults.standard

    func buttonAccessory() {
        let starButton = UIButton(type: .system)
        starButton.setImage(#imageLiteral(resourceName: "favoriteStar"), for: .normal)
        starButton.frame = CGRect(x: 0, y: 0, width: 30, height: 30)
        starButton.tintColor = AppColors.uiColor(.favorite)
        starButton.addTarget(self, action: #selector(didTapButton), for: .touchUpInside)
        accessoryView = starButton
    }

    @objc func didTapButton(_ sender: Any) {
        delegate?.didTapButton(cell: self, didTappedThe: sender as? UIButton)
    }

    // MARK: - Repositories Cell Data

    func cellData( with model: Repository ) {
        self.userRepoName?.text = model.repositoryName
        self.userRepoDescription?.text = model.repositoryDescription
        self.userRepoStars?.text = String(model.repositoryStars ?? 0)
        self.userRepoLangauge?.text = model.repositoryLanguage
    }

    func cellData(with model: SavedRepositories) {
        self.userRepoName?.text = model.repoName
        self.userRepoDescription?.text = model.repoDescription
        self.userRepoStars?.text = String(model.repoStars)
        self.userRepoLangauge?.text = model.repoProgrammingLanguage
    }
}
