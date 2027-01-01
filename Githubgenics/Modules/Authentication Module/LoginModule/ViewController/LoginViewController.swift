//
//  LoginViewController.swift
//  Githubgenics
//
//  Created by Ali Fayed on 21/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import DesignSystem
import Security
import UIKit
import SafariServices
import AuthenticationServices

class LoginViewController: CommonViews {

    @IBOutlet weak var signInWithGitHub: UIButton!
    @IBOutlet weak var privacy: UIButton!
    @IBOutlet weak var term: UIButton!
    @IBOutlet weak var annd: UILabel!
    @IBOutlet weak var bySign: UILabel!
    var webAuthenticationSession: ASWebAuthenticationSession?

    override func viewDidLoad() {
        super.viewDidLoad()
        initView()
    }

    func initView() {
        signInWithGitHub.layer.cornerRadius = 20
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = true
        navigationController?.isToolbarHidden = true
        navigationController?.isNavigationBarHidden = true
        signInWithGitHub.setTitle(Titles.signInWithGithubTitle, for: .normal)
        privacy.setTitle(Titles.privacyPolicyTitle, for: .normal)
        term.setTitle(Titles.termsOfUseTitle, for: .normal)
        annd.text = Titles.annd
        bySign.text = Titles.bySign
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.isNavigationBarHidden = true
        navigationController?.isToolbarHidden = true
        signInWithGitHub.layer.cornerRadius = 20
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        signInWithGitHub.layer.cornerRadius = 20
    }

    @IBAction func privacyPolicy(_ sender: Any) {
        let privacyURL = "https://docs.github.com/en/github/site-policy/github-privacy-statement"
        guard let url = URL.safeHTTPURL(from: privacyURL) else { return }
        let safariVC = SFSafariViewController(url: url)
        self.present(safariVC, animated: true)
    }

    @IBAction func terms(_ sender: Any) {
        let termsURL = "https://docs.github.com/en/github/site-policy/github-terms-of-service"
        guard let url = URL.safeHTTPURL(from: termsURL) else { return }
        let safariVC = SFSafariViewController(url: url)
        self.present(safariVC, animated: true)
    }

    @IBAction func signIn(_ sender: Any) {
        // vibaration when sign in
        HapticsManger.shared.selectionVibrate(for: .medium)
        let sheet = UIAlertController(title: "", message: Titles.makeSure, preferredStyle: .actionSheet)
        sheet.addAction(UIAlertAction(title: Titles.signInWithGithubTitle, style: .default, handler: { [weak self] _ in
            self?.getGitHubAccessToken()
        }))

        // sheet alert between guest and authenticated member
        sheet.addAction(UIAlertAction(title: Titles.guestModeTitle, style: .default, handler: { [weak self] _ in
            guard let self else { return }
            let alert = UIAlertController(title: "", message: Titles.byContinue, preferredStyle: .alert)
            alert.view.tintColor = AppColors.uiColor(.alertTint)
            let action = UIAlertAction(title: Titles.continueLabel, style: .default) { [weak self] _ in
                let tabBarView = TabBarViewController.instaintiate(on: .tabBarView)
                tabBarView.modalPresentationStyle = .fullScreen
                self?.navigationController?.pushViewController(tabBarView, animated: true)
            }
            action.setValue(AppColors.uiColor(.textPrimary), forKey: "titleTextColor")
            alert.addAction(action)
            self.present(alert, animated: true)
        }))
        sheet.addAction(UIAlertAction(title: Titles.cancel, style: .cancel, handler: nil ))
        present(sheet, animated: true)
    }
}

extension LoginViewController {

    private static func generateOAuthState() -> String? {
        var bytes = [UInt8](repeating: 0, count: 32)
        let status = SecRandomCopyBytes(kSecRandomDefault, bytes.count, &bytes)
        guard status == errSecSuccess else { return nil }
        return Data(bytes).base64EncodedString()
            .replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
    }

    static func extractOAuthCode(from callbackURL: URL, expectedState: String) -> String? {
        guard
            callbackURL.scheme?.lowercased() == Constants.redirectURI.lowercased(),
            let components = URLComponents(url: callbackURL, resolvingAgainstBaseURL: false),
            let items = components.queryItems,
            let returnedState = items.first(where: { $0.name == "state" })?.value,
            returnedState == expectedState,
            let code = items.first(where: { $0.name == "code" })?.value,
            !code.isEmpty
        else {
            return nil
        }
        return code
    }

    func getGitHubAccessToken() {
        guard Constants.isOAuthConfigured, let oauthState = Self.generateOAuthState() else {
            AppLogger.auth.error("Cannot start OAuth flow: missing configuration or random state")
            handlesignin(success: false)
            return
        }
        var authorizeURLComponents = URLComponents(string: Constants.authorizeURL)
        authorizeURLComponents?.queryItems = [
            URLQueryItem(name: "client_id", value: Constants.clientID),
            URLQueryItem(name: "scope", value: Constants.scope),
            URLQueryItem(name: "state", value: oauthState)
        ]
        guard let authorizeURL = authorizeURLComponents?.url else {
            return
        }
        webAuthenticationSession = ASWebAuthenticationSession(
            url: authorizeURL,
            callbackURLScheme: Constants.redirectURI) { [weak self] (callBack: URL?, error: Error?) in
            guard
                let self,
                error == nil,
                let successURL = callBack,
                let accessCode = Self.extractOAuthCode(from: successURL, expectedState: oauthState)
            else {
                self?.handlesignin(success: false)
                return
            }
            // fetch token using access code
            TokenManager.shared.fetchAccessToken(accessToken: accessCode) { [weak self] isSuccess in
                self?.handlesignin(success: isSuccess)
            }
        }
        webAuthenticationSession?.prefersEphemeralWebBrowserSession = true
        webAuthenticationSession?.presentationContextProvider = self
        webAuthenticationSession?.start()
    }

    private func handlesignin(success: Bool) {
        DispatchQueue.main.async {
            guard success else {
                let alert = UIAlertController(title: "Oops", message: "Something went wrong signing in.", preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "Dismiss", style: .cancel, handler: nil))
                self.present(alert, animated: true)
                return
            }
            let tabBarView = TabBarViewController.instaintiate(on: .tabBarView)
            tabBarView.modalPresentationStyle = .fullScreen
            self.navigationController?.pushViewController(tabBarView, animated: true)
        }
    }
}

extension LoginViewController: ASWebAuthenticationPresentationContextProviding {
    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        return view.window ?? ASPresentationAnchor()
    }
}
