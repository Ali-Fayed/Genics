//
//  TableViewExtension.swift
//  Githubgenics
//
//  Created by Ali Fayed on 17/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Foundation
import UIKit

extension UITableView {

    func registerCellNib<Cell: UITableViewCell>(cellClass: Cell.Type) {
        self.register(UINib(nibName: String(describing: Cell.self), bundle: nil), forCellReuseIdentifier: String(describing: Cell.self))
    }

    func dequeue<Cell: UITableViewCell>() -> Cell {
        let identifier = String(describing: Cell.self)
        guard let cell = self.dequeueReusableCell(withIdentifier: identifier) as? Cell else {
            AppLogger.interface.error("Failed to dequeue reusable cell with identifier \(identifier, privacy: .public)")
            return Cell(style: .default, reuseIdentifier: identifier)
        }
        return cell
    }

}
