//
//  IssuesTableViewCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 08/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

class IssuesTableViewCell: UITableViewCell {

    func cellViewModel(with model: Issue) {
        textLabel?.text = model.issueTitle
        detailTextLabel?.text = model.issueState
    }

}
