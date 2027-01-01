//
//  CellDelegate.swift
//  Githubgenics
//
//  Created by Ali Fayed on 11/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit

protocol DetailViewCellDelegate: AnyObject {
    func didTapButton(cell: ReposTableViewCell, didTappedThe button: UIButton?)
}
