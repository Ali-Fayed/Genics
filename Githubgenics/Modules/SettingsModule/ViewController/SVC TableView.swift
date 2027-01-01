//
//  SVC TableView.swift
//  Githubgenics
//
//  Created by Ali Fayed on 10/04/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import UIKit
import CoreData
import SafariServices

extension SettingsViewController {

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return  3
        case 1:
            return 2
        case 2:
            return 1
        default:
            return 1
        }
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
        4
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            if indexPath.row == 0 {
                let cell = tableView.dequeue() as DarkModeCell
                cell.darkModeLabel?.text = setting
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
                cell.textLabel?.text = settings[indexPath.row]
                return cell
            }

        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath )
            cell.textLabel?.text = policy[indexPath.row]
            cell.accessoryType = .disclosureIndicator
            return cell
        case 2:
            let cell = tableView.dequeue() as LanguageCell
            return cell
        default:
            let cell = tableView.dequeue() as SignOutCell
            return cell
        }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        switch indexPath.section {
        case 0:
            handleGeneralSelection(row: indexPath.row)
        case 1:
            handlePolicySelection(row: indexPath.row)
        case 2:
            openSystemSettings()
        default:
            handleAccountSelection()
        }
    }

    private func handleGeneralSelection(row: Int) {
        switch row {
        case 0:
            break
        case 1:
            batchDelete(entityNames: [Entities.searchHistoryEntity, Entities.lastSearchEntity], label: "search history records")
        default:
            batchDelete(entityNames: [Entities.usersEntity, Entities.repositoryEntity], label: "bookmark records")
        }
    }

    private func batchDelete(entityNames: [String], label: String) {
        do {
            for entityName in entityNames {
                let request = NSFetchRequest<NSFetchRequestResult>(entityName: entityName)
                try context.execute(NSBatchDeleteRequest(fetchRequest: request))
            }
            try context.save()
            DispatchQueue.main.async {
                HapticsManger.shared.selectionVibrate(for: .heavy)
            }
        } catch {
            AppLogger.storage.error("Failed to clear \(label, privacy: .public): \(error.localizedDescription, privacy: .public)")
        }
    }

    private func handlePolicySelection(row: Int) {
        let urlString = row == 0
            ? "https://docs.github.com/en/github/site-policy/github-privacy-statement"
            : "https://docs.github.com/en/github/site-policy/github-terms-of-service"
        guard let url = URL.safeHTTPURL(from: urlString) else { return }
        let safariVC = SFSafariViewController(url: url)
        self.present(safariVC, animated: true)
    }

    private func openSystemSettings() {
        guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else { return }
        if UIApplication.shared.canOpenURL(settingsUrl) {
            UIApplication.shared.open(settingsUrl, completionHandler: { success in
                AppLogger.interface.debug("Opened system settings: \(success, privacy: .public)")
            })
        }
    }

    private func handleAccountSelection() {
        if isLoggedIn {
            navigationController?.popViewController(animated: true)
            TokenManager.shared.clearAccessToken()
        } else {
            let loginView = LoginViewController.instaintiate(on: .loginView)
            loginView.hidesBottomBarWhenPushed = true
            loginView.getGitHubAccessToken()
            navigationController?.pushViewController(loginView, animated: true)
        }
    }

    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        let headerText = UILabel()
        switch section {
        case 0:
            headerText.text = Titles.generalHeaderTitle
        case 1:
            headerText.text = Titles.policyHeaderTitle
        case 2:
            headerText.text = Titles.languageHeaderTitle
        default:
            headerText.text = Titles.accountHeaderTitle
        }
        return headerText.text
    }
}
