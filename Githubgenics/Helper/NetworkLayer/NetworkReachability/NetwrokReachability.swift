//
//  NetwrokReachability.swift
//  Githubgenics
//
//  Created by Ali Fayed on 30/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import Network
import UIKit

final class GitNetwrokReachability {

    static let shared = GitNetwrokReachability()
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "comm.product.Genics.reachability")
    private var isMonitoring = false

    let offlineAlertController: UIAlertController = {
        let alert = UIAlertController(title: "Internet Error", message: Messages.internetError, preferredStyle: .alert)
        let action = UIAlertAction(title: "Try Again", style: .default) { _ in
            DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                GitNetwrokReachability.shared.retryOnce()
            }
        }
        alert.addAction(action)
        return alert
    }()

    let connectionFailed: UIAlertController = {
        let alert = UIAlertController(title: "No Internet", message: "You are now in offline mode", preferredStyle: .alert)
        let action = UIAlertAction(title: "OK", style: .default) { _ in }
        alert.addAction(action)
        return alert
    }()

    func startNetworkMonitoring() {
        guard !isMonitoring else { return }
        isMonitoring = true
        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                guard let self else { return }
                if path.status == .satisfied {
                    self.dismissOfflineAlert()
                } else {
                    self.showOfflineAlert()
                }
            }
        }
        monitor.start(queue: queue)
    }

    func stopNetworkMonitoring() {
        monitor.cancel()
        isMonitoring = false
    }

    func retryOnce() {
        DispatchQueue.main.async { [weak self] in
            guard let self else { return }
            if self.monitor.currentPath.status == .satisfied {
                self.dismissOfflineAlert()
            } else {
                self.show()
            }
        }
    }

    func showOfflineAlert() {
        let rootViewController = UIApplication.shared.activeRootViewController
        guard rootViewController?.presentedViewController == nil else { return }
        rootViewController?.present(offlineAlertController, animated: true, completion: nil)
    }

    func show() {
        let rootViewController = UIApplication.shared.activeRootViewController
        guard rootViewController?.presentedViewController == nil else { return }
        rootViewController?.present(connectionFailed, animated: true, completion: nil)
    }

    func dismissOfflineAlert() {
        let rootViewController = UIApplication.shared.activeRootViewController
        if rootViewController?.presentedViewController === offlineAlertController
            || rootViewController?.presentedViewController === connectionFailed {
            rootViewController?.dismiss(animated: true, completion: nil)
        }
    }
}
