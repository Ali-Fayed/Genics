//
//  CM TableView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 08/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import SafariServices

extension CommitsViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfCommitCell
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeue() as CommitsCell
        cell.cellData(with: viewModel.getCommitViewModel(at: indexPath))
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60
    }

    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
       showTableViewSpinner(tableView: tableView)
        viewModel.fetchMoreCommits(
            indexPath: indexPath,
            footerView: tableFooterView,
            tableView: tableView,
            loadingSpinner: loadingSpinner,
            page: pageNo
        )
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard
            let commit = viewModel.commits[safe: indexPath.row],
            let url = URL.safeHTTPURL(from: commit.commitURL)
        else { return }
        let safariVC = SFSafariViewController(url: url)
        self.present(safariVC, animated: true)
    }
}
