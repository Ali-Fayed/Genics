//
//  TokenManager.swift
//  Githubgenics
//
//  Created by Ali Fayed on 30/12/2020.
//  Copyright © 2020 Githubgenics. All rights reserved.
//

import Foundation

class TokenManager {

    let userAccount = "accessToken"
    static let shared = TokenManager()

    func fetchAccessToken(accessToken: String, completion: @escaping (Bool) -> Void) {
        guard Constants.isOAuthConfigured else {
            AppLogger.auth.error("OAuth credentials are not configured")
            completion(false)
            return
        }
        NetworkingManger.shared.performRequest(
            dataModel: AccessToken.self,
            requestData: GitRequestRouter.gitAccessToken(accessToken)
        ) { result in
            switch result {
            case .success(let token):
                TokenManager.shared.saveAccessToken(gitToken: token)
                completion(true)
            case .failure:
                completion(false)
            }
        }
    }

    let secureStore: GitSecureStore = {
        let accessTokenQueryable = GenericPasswordQueryable(service: "GitHubService")
        return GitSecureStore(secureStoreQueryable: accessTokenQueryable)
    }()

    func saveAccessToken(gitToken: AccessToken) {
        do {
            try secureStore.setValue(gitToken.accessToken, for: userAccount)
        } catch {
            AppLogger.auth.error("Failed to save access token to Keychain")
        }
    }

    func fetchAccessToken() -> String? {
        do {
            return try secureStore.getValue(for: userAccount)
        } catch {
            AppLogger.auth.error("Failed to fetch access token from Keychain")
        }
        return nil
    }

    func clearAccessToken() {
        let existingToken = fetchAccessToken()
        do {
            try secureStore.removeValue(for: userAccount)
        } catch {
            AppLogger.auth.error("Failed to clear access token from Keychain")
        }
        if let existingToken {
            revokeAccessTokenOnServer(existingToken)
        }
    }

    private func revokeAccessTokenOnServer(_ token: String) {
        guard
            Constants.isOAuthConfigured,
            let url = URL(string: "https://api.github.com/applications/\(Constants.clientID)/token"),
            let body = try? JSONSerialization.data(withJSONObject: ["access_token": token])
        else {
            return
        }
        let credentialsData = Data("\(Constants.clientID):\(Constants.clientSecret)".utf8)
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Basic \(credentialsData.base64EncodedString())", forHTTPHeaderField: "Authorization")
        request.httpBody = body

        URLSession.shared.dataTask(with: request) { _, response, error in
            if let error {
                AppLogger.auth.error("Failed to revoke OAuth token on server: \(error.localizedDescription, privacy: .public)")
                return
            }
            let statusCode = (response as? HTTPURLResponse)?.statusCode ?? -1
            AppLogger.auth.debug("Server token revocation finished with status \(statusCode, privacy: .public)")
        }.resume()
    }
}
