//
//  GithubViewController.swift
//  Githubgenics
//
//  Created by Ali Fayed on 16/03/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import DesignSystem
import UIKit
import WebKit

class GithubViewController: CommonViews, WKNavigationDelegate {

    private let webView: WKWebView = {
        let prefs = WKWebpagePreferences()
        prefs.allowsContentJavaScript = true
        let config = WKWebViewConfiguration()
        config.defaultWebpagePreferences = prefs
        let webView = WKWebView(frame: .zero, configuration: config)
        return webView
    }()

    public var completetionHandler: ((Bool) -> Void)?

    // MARK: - ViewLifeCycle

    override func viewDidLoad() {
        super.viewDidLoad()
        initView()
        initWebView()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        navigationItem.largeTitleDisplayMode = .always
        navigationController?.navigationBar.prefersLargeTitles = true
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        webView.frame = view.bounds
    }

    func initView() {
        view.backgroundColor = AppColors.uiColor(.systemBackground)
        view.addSubview(webView)
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }

    func initWebView() {
        let githubURL = "https://github.com/"
        if let fileUrl = URL.safeHTTPURL(from: githubURL) {
            webView.load(URLRequest(url: fileUrl))
        }
        navigationItem.rightBarButtonItems = [
            UIBarButtonItem(title: ">", style: .plain, target: self, action: #selector(goForwardTapped)),
            UIBarButtonItem(title: "<", style: .plain, target: self, action: #selector(goBackTapped))
        ]
        let swipeLeftRecognizer = UISwipeGestureRecognizer(target: self, action: #selector(goForward(recognizer:)))
        let swipeRightRecognizer = UISwipeGestureRecognizer(target: self, action: #selector(goBack(recognizer:)))
        swipeLeftRecognizer.direction = .left
        swipeRightRecognizer.direction = .right
        webView.addGestureRecognizer(swipeLeftRecognizer)
        webView.addGestureRecognizer(swipeRightRecognizer)
        webView.navigationDelegate = self
    }
    // MARK: - WebView Navigation
    @objc func goForwardTapped() {
        if webView.canGoForward {
            webView.goForward()
        }
        HapticsManger.shared.selectionVibrate(for: .light)
    }

    @objc func goBackTapped() {
        if webView.canGoBack {
            webView.goBack()
        }
        HapticsManger.shared.selectionVibrate(for: .light)
    }

    @objc func goForward(recognizer: UISwipeGestureRecognizer) {
        if recognizer.direction == .left, webView.canGoForward {
            webView.goForward()
        }
        HapticsManger.shared.selectionVibrate(for: .light)
    }

    @objc func goBack(recognizer: UISwipeGestureRecognizer) {
        if recognizer.direction == .right, webView.canGoBack {
            webView.goBack()
        }
        HapticsManger.shared.selectionVibrate(for: .light)
    }

    @objc func refresh() {
        webView.reload()
    }

    static func isAllowedWebURL(_ url: URL) -> Bool {
        guard
            let scheme = url.scheme?.lowercased(),
            scheme == "https",
            let host = url.host?.lowercased()
        else {
            return false
        }
        let allowedHosts = ["github.com", "github.blog", "docs.github.com"]
        let isAllowedHost = allowedHosts.contains(host)
            || host.hasSuffix(".github.com")
            || host.hasSuffix(".githubusercontent.com")
        guard isAllowedHost else { return false }

        let path = url.path.lowercased()
        if host == "github.com", path == "/login" || path.hasPrefix("/login/") || path == "/session" {
            return false
        }
        return true
    }

    func webView(
        _ webView: WKWebView,
        decidePolicyFor navigationAction: WKNavigationAction,
        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
    ) {
        guard let url = navigationAction.request.url, Self.isAllowedWebURL(url) else {
            AppLogger.network.warning("Blocked disallowed web view navigation")
            decisionHandler(.cancel)
            return
        }
        decisionHandler(.allow)
    }
}
