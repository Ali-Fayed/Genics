//
//  SearchHistoryCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/03/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

class SearchHistoryCell: UITableViewCell {

    func cellData(with model: SearchHistory) {
        textLabel?.text = model.keyword
        accessoryView = UIImageView(image: UIImage(systemName: "arrow.up.backward"))
    }

}
