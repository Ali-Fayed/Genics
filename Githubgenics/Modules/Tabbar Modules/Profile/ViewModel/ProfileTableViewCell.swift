//
//  ProfileTableViewCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 10/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

class ProfileTableViewCell: UITableViewCell {
    func cellData(with model: ProfileTableData) {
        textLabel?.text = model.cellHeader
        imageView?.image = UIImage(named: model.image)
        imageView?.layer.cornerRadius = 10
        imageView?.clipsToBounds = true
    }

}
