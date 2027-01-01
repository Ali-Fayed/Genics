//
//  SearchHstoryCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 07/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

class SearchHstoryCell: UITableViewCell {
    func getData(with model: SearchHistory) {
        textLabel?.text = model.keyword
        accessoryView = UIImageView(image: UIImage(systemName: "arrow.up.backward"))
    }
}
