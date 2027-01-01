//
//  PublicReposViewController.swift
//  Githubgenics
//
//  Created by Ali Fayed on 22/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import SafariServices
import JGProgressHUD

class PublicReposViewController: CommonViews {

    @IBOutlet weak var tableView: UITableView!
    var starButton = [Int: Bool]()
    lazy var viewModel: PublicReposViewModel  = {
       return PublicReposViewModel()
   }()

    override func viewDidLoad() {
        super.viewDidLoad()
        initView()
        initViewModel()
    }

    func initView() {
        title = Titles.repositoriesViewTitle
        tableView.registerCellNib(cellClass: ReposTableViewCell.self)
        renderStarState()
        conditionLabel.text = Titles.searchForRepos
        tableView.tableFooterView = tableFooterView
        tableView.addSubview(refreshControl)
        view.addSubview(conditionLabel)
        navigationItem.largeTitleDisplayMode = .always
        navigationController?.navigationBar.prefersLargeTitles = true
    }

    func initViewModel() {
        viewModel.renderClickedUserPublicRepositories(
            tableView: tableView,
            view: view,
            loadingSpinner: loadingSpinner,
            conditionLabel: conditionLabel
        )
    }

    // frame and layout
    override func viewDidLayoutSubviews() {
        conditionLabel.frame = CGRect(x: view.width/4, y: (view.height-200)/2, width: view.width/2, height: 200)
    }

    // load button state UD
    func renderStarState() {
        guard
            let userName = viewModel.passedUser?.userName,
            let checks = UserDefaults.standard.data(forKey: userName)
        else { return }
        do {
            let decoded = try NSKeyedUnarchiver.unarchivedObject(
                ofClasses: [NSDictionary.self, NSNumber.self],
                from: checks
            ) as? [Int: Bool]
            if let decoded {
                starButton = decoded
            }
        } catch {
            AppLogger.storage.error("Failed to decode saved star state for public repos: \(error.localizedDescription, privacy: .public)")
        }
    }

    // save button state in UD
    func saveStarState() {
        guard let userName = viewModel.passedUser?.userName else { return }
        do {
            let archived = try NSKeyedArchiver.archivedData(withRootObject: starButton, requiringSecureCoding: true)
            UserDefaults.standard.set(archived, forKey: userName)
        } catch {
            AppLogger.storage.error("Failed to archive star state for public repos: \(error.localizedDescription, privacy: .public)")
        }
    }

}
