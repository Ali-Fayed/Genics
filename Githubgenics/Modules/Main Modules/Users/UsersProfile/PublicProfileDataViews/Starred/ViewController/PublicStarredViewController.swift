//
//  PublicStarredViewController.swift
//  Githubgenics
//
//  Created by Ali Fayed on 22/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import JGProgressHUD
import SafariServices

class PublicStarredViewController: CommonViews {

    weak var delegate: DetailViewCellDelegate?
    var starButton = [Int: Bool]()
    @IBOutlet weak var tableView: UITableView!

    lazy var viewModel: PublicStarredViewModel = {
       return PublicStarredViewModel()
   }()

    override func viewDidLoad() {
        super.viewDidLoad()
        initView()
        initViewModel()
    }

    func initView() {
        title = Titles.starredViewTitle
        tableView.registerCellNib(cellClass: ReposTableViewCell.self)
        view.addSubview(conditionLabel)
        tableView.addSubview(refreshControl)
        tableView.tableFooterView = tableFooterView
        renderStarState()
        conditionLabel.text = Titles.noStarred
    }

    func initViewModel() {
        viewModel.loadStarred(tableView: tableView, view: view, loadingSpinner: loadingSpinner, conditionLabel: conditionLabel)
    }

    // frame and layout
    override func viewDidLayoutSubviews() {
        conditionLabel.frame = CGRect(x: view.width/4, y: (view.height-200)/2, width: view.width/2, height: 200)
    }

    // load button state UD
    func renderStarState() {
        guard
            let userURL = viewModel.passedUser?.userURL,
            let checks = UserDefaults.standard.data(forKey: userURL)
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
            AppLogger.storage.error(
                "Failed to decode saved star state for public starred repos: \(error.localizedDescription, privacy: .public)"
            )
        }
    }

    // save button state in UD
    func saveStarState() {
        guard let userURL = viewModel.passedUser?.userURL else { return }
        do {
            let archived = try NSKeyedArchiver.archivedData(withRootObject: starButton, requiringSecureCoding: true)
            UserDefaults.standard.set(archived, forKey: userURL)
        } catch {
            AppLogger.storage.error(
                "Failed to archive star state for public starred repos: \(error.localizedDescription, privacy: .public)"
            )
        }
    }

}
