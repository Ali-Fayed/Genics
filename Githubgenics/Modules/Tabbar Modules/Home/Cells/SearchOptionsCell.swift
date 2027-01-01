//
//  SearchOptionsCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 07/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

class SearchOptionsCell: UITableViewCell {
    func getData(with model: ProfileTableData, with searchText: String) {
        textLabel?.text = model.cellHeader + " with " + "'" + searchText + "'"
        imageView?.image = UIImage(named: model.image)
    }
}
