//
//  ExploreViewController.swift
//  Githubgenics
//
//  Created by Ali Fayed on 21/03/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import DesignSystem
import UIKit

class ExploreViewController: CommonViews {

    var bestRepos = [Repository]()
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Explore"
        tableView.addSubview(refreshControl)
    }
}
// MARK: - TableView
extension ExploreViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        3
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return  1
        case 1:
            return 1
        default:
            return 1
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeue() as TableViewCell
            return cell
        case 1:
            let cell = tableView.dequeue() as TableViewCell
            return cell
        default:
            let cell = tableView.dequeue() as TableViewCell
            return cell
        }
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        switch indexPath.section {
        case 0:
            break
        case 1:
            break
        default:
            break
        }
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        switch section {
        case 0:
            return 15
        case 1:
            return 40
        default:
            return 40
        }
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        switch section {
        case 0:
            return nil
        case 1:
            return AppSectionHeader(width: view.frame.size.width, title: "Trending Today")
        default:
            return AppSectionHeader(width: view.frame.size.width, title: "For You")
        }
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch indexPath.section {
        case 0:
            return 400
        case 1:
            return 400
        default:
           return 400
        }
    }
}
