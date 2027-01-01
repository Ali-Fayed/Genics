//
//  LanguageCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 17/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

class LanguageCell: UITableViewCell {

    @IBOutlet weak var language: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        language.text = Titles.langauge
    }

}
