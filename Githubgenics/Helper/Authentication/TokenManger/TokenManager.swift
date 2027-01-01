//
//  TokenManager.swift
//  Githubgenics
//
//  Created by Ali Fayed on 30/12/2020.
//

class TokenManager {
    
    let userAccount = "accessToken"
    static let shared = TokenManager()
    
    func fetchAccessToken(accessToken: String, completion: @escaping (Bool) -> Void) {
        NetworkingManger.shared.afSession.request(GitRequestRouter.gitAccessToken(accessToken))
            .responseDecodable(of: AccessToken.self) { response in
                guard let token = response.value else { return completion(false) }
                TokenManager.shared.saveAccessToken(gitToken: token)
                completion(true)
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
        do {
            try secureStore.removeValue(for: userAccount)
        } catch {
            AppLogger.auth.error("Failed to clear access token from Keychain")
        }
    }
}
