//
//  PRRVC TableView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 09/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import DesignSystem
import UIKit
import SafariServices

extension PublicReposViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfReposCells
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeue() as ReposTableViewCell
        cell.cellData(with: viewModel.getReposViewModel(at: indexPath))
        // cell delegatation to make specific actions
        cell.delegate = self
        cell.buttonAccessory()
        // handle starbutton
        if let isStarred = starButton[indexPath.row] {
            cell.accessoryView?.tintColor = isStarred ? AppColors.uiColor(.favorite) : AppColors.uiColor(.disabledTint)
        } else {
            starButton[indexPath.row] = false
            cell.accessoryView?.tintColor = AppColors.uiColor(.disabledTint)
        }
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 100
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard let navigationController else { return }
        viewModel.pushToDestnationVC(
            indexPath: indexPath,
            navigationController: navigationController,
            view: view,
            tableView: tableView,
            loadingSpinner: loadingSpinner
        )
    }

    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
        showTableViewSpinner(tableView: tableView)
        viewModel.fetchMoreRepositories(
            at: indexPath,
            tableView: tableView,
            tableFooterView: tableFooterView,
            loadingSpinner: loadingSpinner
        )
    }

    func tableView(
        _ tableView: UITableView,
        contextMenuConfigurationForRowAt indexPath: IndexPath,
        point: CGPoint
    ) -> UIContextMenuConfiguration? {
        let identifier = "\(String(describing: index))" as NSString
        return UIContextMenuConfiguration( identifier: identifier, previewProvider: nil) { [weak self] _ in

            let bookmarkAction = UIAction(title: "Bookmark", image: UIImage(systemName: "bookmark.fill")) { [weak self] _ in
                self?.viewModel.saveRepoToBookmarks(at: indexPath)
            }

            let safariAction = UIAction(
                title: Titles.openInSafari,
                image: UIImage(systemName: "link")) { [weak self] _ in
                self?.openInSafari(indexPath: indexPath)
            }

            let shareAction = UIAction(
                title: Titles.share,
                image: UIImage(systemName: "square.and.arrow.up")) { [weak self] _ in
                self?.share(indexPath: indexPath)
            }

            return UIMenu(title: "", image: nil, children: [safariAction, bookmarkAction, shareAction])
        }
    }

    func tableView(_ tableView: UITableView, willSelectRowAt indexPath: IndexPath) -> IndexPath? {
        viewModel.repository = viewModel.getReposViewModel(at: indexPath)
        return indexPath
    }

    // MARK: - Actions

    func openInSafari(indexPath: IndexPath) {
        guard
            let repository = self.viewModel.repositoryModel[safe: indexPath.row],
            let url = URL.safeHTTPURL(from: repository.repositoryURL)
        else { return }
        let safariVC = SFSafariViewController(url: url)
        self.present(safariVC, animated: true)
    }
    func share(indexPath: IndexPath) {
        let repositoryURL = self.viewModel.getReposViewModel(at: indexPath).repositoryURL
        let sheetVC = UIActivityViewController(activityItems: [repositoryURL], applicationActivities: nil)
        HapticsManger.shared.selectionVibrate(for: .medium)
        self.present(sheetVC, animated: true)
    }
}

// MARK: - cell delegate

extension PublicReposViewController: DetailViewCellDelegate {

    func didTapButton(cell: ReposTableViewCell, didTappedThe button: UIButton?) {
        guard let indexPath = tableView.indexPath(for: cell) else {
            return
        }
        if let cell = tableView.cellForRow(at: indexPath as IndexPath) {
            if AppColors.isFavoriteTint(cell.accessoryView?.tintColor) {
                cell.accessoryView?.tintColor = AppColors.uiColor(.disabledTint)
                starButton[indexPath.row] = false
            } else {
                // handle starbutton and save repos to database
                HapticsManger.shared.selectionVibrate(for: .medium)
                cell.accessoryView?.tintColor = AppColors.uiColor(.favorite)
                starButton[indexPath.row] = true
                viewModel.saveRepoToBookmarks(at: indexPath)
            }
        }
        saveStarState()
    }
}
