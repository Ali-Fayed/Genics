//
//  OrgsTableViewCell.swift
//  Githubgenics
//
//  Created by Ali Fayed on 09/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

class OrgsTableViewCell: UITableViewCell {

    func cellData(with model: Orgs) {
        textLabel?.text = model.orgName
        detailTextLabel?.text = model.orgDescription
    }

}
