//
//  NetwrokReachability.swift
//  Githubgenics
//
//  Created by Ali Fayed on 30/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import UIKit
import Alamofire

class GitNetwrokReachability {

    static let shared = GitNetwrokReachability()
    let reachabilityManager = NetworkReachabilityManager(host: "www.google.com")
    let offlineAlertController: UIAlertController = {
        let alert = UIAlertController(title: "Internet Error", message: Messages.internetError, preferredStyle: .alert)
        let action = UIAlertAction(title: "Try Again", style: .default) {_ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                GitNetwrokReachability.shared.retryOnce()
            }
        }
        alert.addAction(action)
        return alert
    }()

    let connectionFailed: UIAlertController = {
        let alert = UIAlertController(title: "No Internet", message: "You are now in offline mode", preferredStyle: .alert)
        let action = UIAlertAction(title: "OK", style: .default) {_ in

        }
        alert.addAction(action)
        return alert
    }()

    func startNetworkMonitoring() {
        reachabilityManager?.startListening { [weak self] status in
            switch status {
            case .notReachable:
                self?.showOfflineAlert()
            case .reachable(.cellular):
                self?.dismissOfflineAlert()
            case .reachable(.ethernetOrWiFi):
                self?.dismissOfflineAlert()
            case .unknown:
                AppLogger.network.debug("Network reachability state unknown")
            }
        }
    }

    func stopNetworkMonitoring() {
        reachabilityManager?.stopListening()
    }

    func retryOnce() {
        reachabilityManager?.startListening { [weak self] status in
            switch status {
            case .notReachable:
                self?.show()
            case .reachable(.cellular):
                self?.dismissOfflineAlert()
            case .reachable(.ethernetOrWiFi):
                self?.dismissOfflineAlert()
            case .unknown:
                AppLogger.network.debug("Network reachability state unknown")
            }
        }
    }

    func showOfflineAlert() {
        let rootViewController = UIApplication.shared.activeRootViewController
        rootViewController?.present(offlineAlertController, animated: true, completion: nil)
    }

    func show() {
        let rootViewController = UIApplication.shared.activeRootViewController
        rootViewController?.present(connectionFailed, animated: true, completion: nil)
    }

    func dismissOfflineAlert() {
        let rootViewController = UIApplication.shared.activeRootViewController
        rootViewController?.dismiss(animated: true, completion: nil)
    }
}
