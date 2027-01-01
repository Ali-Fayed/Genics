//
//  UsersViewModel.swift
//  Githubgenics
//
//  Created by Ali Fayed on 08/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import CoreData
import JGProgressHUD

class UsersViewModel {
    var usersModel = [User]()
    var passedUsers: User?
    var searchHistory = [SearchHistory]()
    var lastSearch = [LastSearch]()
    var pageNo: Int = 1
    var totalPages: Int = 100
    var context: NSManagedObjectContext { DataBaseManger.shared.context }
    var numberOfSearchHistoryCell: Int {
        return searchHistory.count
    }
    var numberOfUsersCells: Int {
        return usersModel.count
    }
    var numberOfLastSearchCells: Int {
        return lastSearch.count
    }
    func getSearchHistoryViewModel(at indexPath: IndexPath ) -> SearchHistory {
        return searchHistory[indexPath.row]
    }
    func getUsersCellsViewModel(at indexPath: IndexPath ) -> User {
        return usersModel[indexPath.row]
    }
    func getLastSearchViewModel(at indexPath: IndexPath ) -> LastSearch {
        return lastSearch[indexPath.row]
    }
    func fetchUsers(tableView: UITableView, searchController: UISearchController, loadingIndicator: JGProgressHUD, query: String) {
        let data = GitRequestRouter.gitSearchUsers(pageNo, query)
        NetworkingManger.shared.performRequest(dataModel: Users.self, requestData: data) { [weak self] (result) in
            switch result {
            case .success(let result):
                DispatchQueue.main.async {
                    if searchController.searchBar.text?.isEmpty == true {
                        self?.usersModel.append(contentsOf: result.items)
                        self?.pageNo += 1
                    } else {
                        self?.usersModel.append(contentsOf: result.items)
                        tableView.isHidden = false
                    }
                    tableView.reloadData()
                    loadingIndicator.dismiss()
                }
            case .failure(let error):
                CustomViews.shared.showAlert(message: error.localizedDescription, title: "Error")
                loadingIndicator.dismiss()
            }
        }
    }
    func recentSearchData(collectionView: UICollectionView, tableView: UITableView) {
            DataBaseManger().fetch(returnType: LastSearch.self) { [weak self] (result) in
                 self?.lastSearch = result
                 collectionView.reloadData()
            DataBaseManger().fetch(returnType: SearchHistory.self) { [weak self] (result) in
                 self?.searchHistory = result
                 tableView.reloadData()
            }
        }
    }
    func excute(tableView: UITableView, collectionView: UICollectionView, label: UILabel) {
        let resetSearchHistory = NSFetchRequest<NSFetchRequestResult>(entityName: Entities.searchHistoryEntity)
        let resetLastSearch = NSFetchRequest<NSFetchRequestResult>(entityName: Entities.lastSearchEntity)
        let resetHistory = NSBatchDeleteRequest(fetchRequest: resetSearchHistory)
        let resetLast = NSBatchDeleteRequest(fetchRequest: resetLastSearch)
        do {
            try context.execute(resetHistory)
            try context.execute(resetLast)
            try context.save()
            DispatchQueue.main.async {
                tableView.reloadData()
                collectionView.reloadData()
                tableView.isHidden = true
                label.isHidden = false
            }
            DataBaseManger().fetch(returnType: LastSearch.self) { [weak self] (result) in
                self?.lastSearch = result
                collectionView.reloadData()
            }
                DataBaseManger().fetch(returnType: SearchHistory.self) { [weak self] (result) in
                    self?.searchHistory = result
                    tableView.reloadData()
                }
            } catch {
                AppLogger.storage.error("Failed to reset recent search history: \(error.localizedDescription, privacy: .public)")
            }
    }
    func saveUserToBookmarks(indexPath: IndexPath) {
        guard let model = usersModel[safe: indexPath.row] else { return }
        let items = UsersDataBase(context: self.context)
        items.userName = model.userName
        items.userAvatar = model.userAvatar
        items.userURL = model.userURL
        DataBaseManger.shared.save(context: self.context)
    }
    func saveToLastSearch(indexPath: IndexPath) {
        guard let model = usersModel[safe: indexPath.row] else { return }
        let items = LastSearch(context: self.context)
        items.userName = model.userName
        items.userAvatar = model.userAvatar
        items.userURL = model.userURL
        DataBaseManger.shared.save(context: self.context)
    }
    func pushWithData(navigationController: UINavigationController) {
        let publicProfileView = PublicUserProfileViewController.instaintiate(on: .publicProfileView)
        publicProfileView.viewModel.passedUser = passedUsers
        publicProfileView.navigationItem.largeTitleDisplayMode = .never
        publicProfileView.navigationController?.navigationBar.prefersLargeTitles = false
        navigationController.pushViewController(publicProfileView, animated: true)
    }
    func deleteAndFetchRecentTableData(indexPath: IndexPath) {
        guard let item = searchHistory[safe: indexPath.row] else { return }
        DataBaseManger.shared.delete(returnType: SearchHistory.self, delete: item)
        DataBaseManger.shared.fetch(returnType: SearchHistory.self) { [weak self] (history) in
            self?.searchHistory = history
        }
    }
    func saveSearchWord(text: String) {
        let history = SearchHistory(context: self.context)
        history.keyword = text
        DataBaseManger.shared.save(context: self.context)
    }
}
