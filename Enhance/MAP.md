# Githubgenics Architecture & File Map

## 1. What the app does

**Githubgenics** (display name: **Genics**, bundle ID: `comm.product.Genics`) is an iOS GitHub client supporting English (`en`) and Arabic (`ar`). Users can sign in with GitHub via OAuth (`ASWebAuthenticationSession`) or continue in Guest Mode (subject to GitHub's unauthenticated rate limit).

Core capabilities:
- **Home**: Quick navigation to Users, Repositories, Issues, and GitHub Website; link to the Githubgenics repository; account mode indicator; global search bar with persistent search history (`SearchHistory`) and scoped search shortcuts (Users, Repositories, Issues).
- **Explore**: Horizontal carousels of popular repositories (currently rendering top Swift repositories).
- **Bookmarks**: Locally saved Users and Repositories stored in Core Data, with live search, swipe-to-delete, Safari/Share context menu, and tapping a bookmarked repo to view its commits.
- **Profile**: Authenticated GitHub user's profile (avatar, name, login, bio, location, followers/following) and drill-downs to Private Repositories, Starred Repositories, and Organizations; plus access to Settings (available in both signed-in and guest modes).
- **Users**: Browse/search GitHub users with pagination, recent searches (`SearchHistory` + `LastSearch` collection), context menu (Open in Safari, Bookmark, Save Avatar Image to Photos, Share), and drill-down to Public User Profile (with Public Repositories, Starred, and Organizations).
- **Repositories & Commits**: Browse/search public GitHub repositories with pagination, bookmarking, Safari/Share context menu, and drill-down to a repository's paginated Commits list (tapping a commit opens it in Safari).
- **Issues**: Browse/search GitHub issues with pagination.
- **GitHub Web**: Embedded `WKWebView` pointing to `https://github.com/` with back/forward navigation.
- **Settings**: Authenticated account header (avatar + ID), Dark Mode toggle, Remove All Search Records, Remove All Bookmarks, Privacy Policy, Terms of Use, Language (opens iOS Settings), and Log Out / Sign in with GitHub.

---

## 2. Screens and how they open

```
LaunchScreen.storyboard
  └─ Main.storyboard (UINavigationController: rootnav)
       └─ SplashViewController (2s Lottie splash; checks Keychain token)
            ├─ [not logged in] ─▶ LoginViewController (LoginView.storyboard)
            │                      ├─ Privacy Policy / Terms ─▶ SFSafariViewController
            │                      ├─ Sign in with GitHub ─▶ ASWebAuthenticationSession ─▶ TabBarViewController
            │                      └─ Guest Mode ─▶ Rate-limit alert ─▶ TabBarViewController
            └─ [logged in] ──────▶ TabBarViewController (TabBarViews.storyboard — 4 UINavigationController tabs)
                 ├─ Tab 0: HomeViewController
                 │    ├─ HomeCordinator.users / .searchUsers ──▶ UsersViewController (Users.storyboard)
                 │    │    └─ Row tap ─────────────────────────▶ PublicUserProfileViewController (PublicProfileView.storyboard)
                 │    │         ├─ ProfileCordinator.publicRepos ───▶ PublicReposViewController (Repos.storyboard) ─▶ CommitsViewController
                 │    │         ├─ ProfileCordinator.publicStarred ─▶ PublicStarredViewController (Starred.storyboard) ─▶ CommitsViewController
                 │    │         ├─ ProfileCordinator.publicOrgs ────▶ PublicOrgsViewController (Orgs.storyboard)
                 │    │         └─ Nav bar Link / Share ────────────▶ SFSafariViewController / UIActivityViewController
                 │    ├─ HomeCordinator.repos / .searchRepos ──▶ RepositoriesViewController (ReposView.storyboard)
                 │    │    └─ Row tap ─────────────────────────▶ CommitsViewController (CommitsView.storyboard) ─▶ SFSafariViewController
                 │    ├─ HomeCordinator.issues / .searchIssues ▶ IssuesViewController (Issues.storyboard)
                 │    ├─ HomeCordinator.githubWebSite ─────────▶ GithubViewController (programmatic WKWebView)
                 │    └─ Repo section ("Genics") ──────────────▶ SFSafariViewController
                 ├─ Tab 1: ExploreViewController
                 │    └─ 3 sections (each embeds horizontal UICollectionView of ExploreCollectionViewCell)
                 ├─ Tab 2: BookmarksViewController
                 │    ├─ Section 0 (Saved User) tap ───────────▶ SFSafariViewController
                 │    ├─ Section 1 (Saved Repo) tap ───────────▶ CommitsViewController
                 │    └─ Context menu ─────────────────────────▶ SFSafariViewController / UIActivityViewController
                 └─ Tab 3: ProfileViewController
                      ├─ ProfileCordinator.privateRepos ───────▶ PrivateReposViewController (Repos.storyboard) ─▶ CommitsViewController
                      ├─ ProfileCordinator.privateStarred ─────▶ PrivateStarredViewController (Starred.storyboard) ─▶ CommitsViewController
                      ├─ ProfileCordinator.privateOrgs ────────▶ PrivateOrgsViewController (Orgs.storyboard)
                      └─ ProfileCordinator.settings ───────────▶ SettingsViewController (Settings.storyboard)
                           ├─ Embedded child VC: HeaderView (SVC Header.swift)
                           ├─ Privacy Policy / Terms ──────────▶ SFSafariViewController
                           ├─ Language ────────────────────────▶ iOS Settings (openSettingsURLString)
                           └─ Account row ─────────────────────▶ Log Out (clears token, pops) / Sign in (OAuth + pushes LoginViewController)
```

---

## 3. Where data is saved

### Core Data (`Githubgenics.xcdatamodeld`, SQLite store `Githubgenics`)
| Entity | Managed Object Class | Attributes | Used By |
|---|---|---|---|
| `LastSearch` | `LastSearch` | `userAvatar: String?`, `userName: String?`, `userURL: String?` | `UsersViewController`, `SettingsViewController` (clear) |
| `SavedRepositories` | `SavedRepositories` | `repoDescription: String?`, `repoName: String?`, `repoProgrammingLanguage: String?`, `repoStars: Float`, `repoURL: String?`, `repoUserFullName: String?` | `RepositoriesViewController`, `PublicReposViewController`, `PublicStarredViewController`, `BookmarksViewController`, `SettingsViewController` (clear) |
| `SavedUsers` | `UsersDataBase` | `userAvatar: String?`, `userName: String?`, `userURL: String?` | `UsersViewController`, `PublicUserProfileViewController`, `BookmarksViewController`, `SettingsViewController` (clear) |
| `SearchHistory` | `SearchHistory` | `keyword: String?` | `HomeViewController`, `UsersViewController`, `SettingsViewController` (clear) |

### Keychain (`GitSecureStore` / `TokenManager`)
| Service | Account Key | Value | Accessibility Today | Target Accessibility |
|---|---|---|---|---|
| `GitHubService` | `accessToken` | GitHub OAuth token (`String`) | Default (unset) | `kSecAttrAccessibleWhenUnlockedThisDeviceOnly` |

### `UserDefaults.standard`
| Key | Type | Written/Read By | Notes |
|---|---|---|---|
| `mySwitch` | `Bool` | `DarkModeCell` | Persists Dark Mode switch state (preserve key or migrate) |
| `<userName>` | `String` (`"on"`/`"off"`) | `PublicUserProfileViewController` | Bookmark button toggle state; **collides** with `PublicReposViewController`! |
| `<userName>` | `Data` (`NSKeyedArchiver` of `[Int: Bool]`) | `PublicReposViewController` | Star button toggle map per row |
| `<userURL>` | `Data` (`NSKeyedArchiver` of `[Int: Bool]`) | `PublicStarredViewController` | Star button toggle map per row |

### System / External Stores
- **Photos Library**: `UsersViewController` context menu ("Save Image") writes avatar `UIImage` via `UIImageWriteToSavedPhotosAlbum` (`NSPhotoLibraryAddUsageDescription`).

---

## 4. What it loads from where

### GitHub OAuth & REST API (`GitRequestRouter`)
- **Auth Injection**: `RequestIntercptor` attaches `Authorization: token <token>` to all requests when a Keychain token exists.
- **OAuth Authorize (Web)**: `https://github.com/login/oauth/authorize?client_id=<redacted>&scope=repo%20user` with callback scheme `githubgenicapp`.

| Endpoint Case | Method | URL | Query / Body | Response Model | Callers |
|---|---|---|---|---|---|
| `gitAccessToken(code)` | `POST` | `https://github.com/login/oauth/access_token` | JSON: `client_id`, `client_secret`, `code`; Header `Accept: application/json` | `AccessToken` | `TokenManager` (`LoginViewController`) |
| `gitAuthenticatedUser` | `GET` | `https://api.github.com/user` | — | Raw JSON (`SwiftyJSON`, keys in `PrivateUser.swift`) | `ProfileViewController`, `HeaderView` (`SVC Header`) |
| `gitAuthenticatedUserRepositories` | `GET` | `https://api.github.com/user/repos` | `per_page=30` | `[Repository]` | `PrivateReposViewModel` |
| `gitAuthenticatedUserStarred` | `GET` | `https://api.github.com/user/starred` | `per_page=30` | `[Repository]` | `PrivateStarredViewModel` |
| `gitAuthenticatedUserOrgs` | `GET` | `https://api.github.com/user/orgs` | `per_page=30` | `[Orgs]` | `PrivateOrgsViewModel` |
| `gitSearchUsers(page, query)` | `GET` | `https://api.github.com/search/users` | `per_page=30&sort=repositories&order=desc&page=&q=` | `UsersModel` (`[User]`) | `UsersViewModel` |
| `gitPublicUserInfo(user)` | `GET` | `https://api.github.com/users/{user}` | — | Raw JSON (`SwiftyJSON`) | `PublicUserProfileViewController` |
| `gitPublicRepositories(page, query)` | `GET` | `https://api.github.com/search/repositories` | `per_page=30&sort=stars&order=desc&page=&q=` | `RepositoriesModel` (`[Repository]`) | `ReposViewModel`, `Explore/TableViewCell` |
| `gitSearchIssues(page, query)` | `GET` | `https://api.github.com/search/issues` | `per_page=30&sort=reactions&order=desc&page=&q=` | `IssuesModel` (`[Issue]`) | `IssuesViewModel` |
| `gitRepositoriesCommits(page, repo)` | `GET` | `https://api.github.com/repos/{repo}/commits` | `per_page=30&page=` | `[Commit]` | `CommitsViewModel` |
| `gitPublicUsersRepositories(page, user)` | `GET` | `https://api.github.com/users/{user}/repos` | `per_page=30&page=` | `[Repository]` | `PublicReposViewModel` |
| `gitPublicUsersStarred(page, user)` | `GET` | `https://api.github.com/users/{user}/starred` | `per_page=30&page=` | `[Repository]` | `PublicStarredViewModel` |
| `gitPublicUsersOrgs(user)` | `GET` | `https://api.github.com/users/{user}/orgs` | — | `[Orgs]` | `OrgsViewModel` |
| *(Unused)* `gitListOrgs`, `gitUsersList`, `gitSearchCommits`, `gitPublicUserFollowers`, `gitPublicUserFollowing`, `gitProjectRepo` | `GET` | `https://api.github.com/...` | — | — | None |

### External Web Links & Reachability
- `https://github.com/` — loaded in `GithubViewController` (`WKWebView`)
- `https://github.com/Ali-Fayed/Githubgenics` — opened in `SFSafariViewController` from `HomeViewController`
- `https://docs.github.com/en/github/site-policy/github-privacy-statement` — opened in `SFSafariViewController` from `LoginViewController` and `SettingsViewController`
- `https://docs.github.com/en/github/site-policy/github-terms-of-service` — opened in `SFSafariViewController` from `LoginViewController` and `SettingsViewController`
- `www.google.com` — reachability host polled by `GitNetwrokReachability` (to be replaced by `NWPathMonitor` / `NetworkObserver`)

### Local Bundle Resources
- `Assets.xcassets`: 10 colorsets, 19 imagesets, `AppIcon.appiconset`
- `Localizable.strings` (`en`, `ar`)
- `loadingspinner.json`: Lottie splash animation

---

## 5. Target Architecture

Following `Enhance/Reference` and Step 12:
- **App Target (`Githubgenics/`)**: `App/` (entry point, delegates, `RootView`, `AppTabView`), `DI/` (`AppContainer`, `SceneContainer`, feature factories), `Navigation/` (`SceneCoordinator`, `SceneState`, `AppTab`), `Modules/` (flow views turning routes into screens), `Resources/` (`AppIcon`, `LaunchScreen`, `PrivacyInfo.xcprivacy`, `loadingspinner.json`), `Previews/`.
- **`Config/`**: `Shared.xcconfig`, `Debug.xcconfig`, `Release.xcconfig`, `Tests.xcconfig`, `UITests.xcconfig`.
- **Local Swift Packages (`Packages/`)**:
  - `Packages/AppFoundation`: Shared non-UI helpers (haptics protocol/service, safe formatting, logger helpers).
  - `Packages/AppResources`: `Localizable.xcstrings` (`L10n`), `Colors.xcassets`, `Assets.xcassets`, `AppSymbols`, `AppColors`, `AppKeys`, `AccessibilityID`, `AppLanguage`.
  - `Packages/CoordinatorKit`: `Coordinator`, `CoordinatorStack`, `NavigationArchive`.
  - `Packages/NetworkKit`: `URLSession`-based `NetworkClient`, `HTTPTransport`, `Route`, `RequestBuilder`, `NetworkInterceptor`, `RetryPolicy`, `NetworkError`, `NetworkObserver`, `ImageLoader` (cache + downsampling + cancellation).
  - `Packages/StorageKit`: Core Data stack & repositories (`Githubgenics.xcdatamodeld` preserved with exact store/entity/attribute names), Keychain store (`kSecAttrAccessibleWhenUnlockedThisDeviceOnly`), `UserDefaults` wrapper.
  - `Packages/DesignSystem`: Design tokens (`AppColors`, `AppFonts`, `AppDimensions`), shared SwiftUI components (`AppText`, `AppButton`, `AppLoading`, `AppMessage`, `AppNavigationRow`, `AppCollection`, etc.).
  - `Packages/Domain`: Pure Swift entities (`User`, `Repository`, `Commit`, `Issue`, `Organization`, `UserProfile`, `SearchHistoryItem`, `Bookmarks`, `AuthSession`, `AppSettings`), repository protocols, and use cases.
  - `Packages/DataLayer`: GitHub REST DTOs, `GitHubRouter`, `GitHubAuthInterceptor`, remote & local repository implementations mapping DTOs/CoreData to `Domain` entities.
  - `Packages/Presentation`: Feature SwiftUI views, `@Observable` view models, feature routes & coordinators (`Auth`, `Home`, `Explore`, `Bookmarks`, `Profile`, `Users`, `Repositories`, `Commits`, `Issues`, `Settings`, `GitHubWeb`).

---

## 6. File-by-File Mapping

### App Entry, Project & Resources
| Current Path | New Place / Disposition |
|---|---|
| `Githubgenics/AppDelegate/AppDelegate.swift` | `Githubgenics/App/App Delegate/AppDelegate.swift` (and `GithubgenicsApp.swift` in Step 19) |
| `Githubgenics/AppDelegate/SceneDelegate.swift` | `Githubgenics/App/App Delegate/SceneDelegate.swift` |
| `Githubgenics/AppDelegate/AppDeepLinks.swift` | Remove (100% commented-out dead code from another app) |
| `Githubgenics/Info.plist` | `Githubgenics/Resources/Info.plist` (or generated/clean `Info.plist` keeping URL schemes & `NSPhotoLibraryAddUsageDescription`) |
| `Githubgenics/Githubgenics.entitlements` | `Githubgenics/Resources/Githubgenics.entitlements` |
| `Githubgenics/Storyboard/Base.lproj/LaunchScreen.storyboard` | `Githubgenics/Resources/Base.lproj/LaunchScreen.storyboard` |
| `Githubgenics/Storyboard/Main.storyboard` | Replaced by SwiftUI root (`Githubgenics/App/RootView.swift`) in Step 19 |
| `Githubgenics/View/ar.lproj/LaunchScreen.strings` | Remove (empty, unreferenced in project) |
| `Githubgenics/Assets/Assets.xcassets` | Split: `AppIcon.appiconset` -> `Githubgenics/Resources/Assets.xcassets`; colors -> `Packages/AppResources/.../Colors.xcassets`; images -> `Packages/AppResources/.../Assets.xcassets` (grouped by feature) |
| `Githubgenics/Helper/Resources/loadingspinner.json` | `Githubgenics/Resources/loadingspinner.json` (or `Packages/AppResources`) |
| `images/1.png`, `images/2.png` | Unused JPEGs outside catalog; list in Step 15 summary and ask user before deleting |

### Helper — Authentication, Network, Storage, Localization, UI Helpers
| Current Path | New Place / Disposition |
|---|---|
| `Githubgenics/Helper/Authentication/KeyChain/GitSecureStore.swift` | `Packages/StorageKit/Sources/StorageKit/KeychainStore.swift` |
| `Githubgenics/Helper/Authentication/KeyChain/GitSecureStoreError.swift` | `Packages/StorageKit/Sources/StorageKit/KeychainError.swift` |
| `Githubgenics/Helper/Authentication/KeyChain/GitSecureStoreQueryable.swift` | `Packages/StorageKit/Sources/StorageKit/KeychainQueryable.swift` |
| `Githubgenics/Helper/Authentication/TokenManger/AccessToken.swift` | `Packages/DataLayer/Sources/DataLayer/Auth/AccessTokenDTO.swift` + `Packages/Domain/Sources/Domain/Auth/AuthToken.swift` |
| `Githubgenics/Helper/Authentication/TokenManger/Constants.swift` | `Packages/DataLayer/Sources/DataLayer/Auth/OAuthConfiguration.swift` (secrets moved out of source in Step 7) |
| `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift` | `Packages/DataLayer/Sources/DataLayer/Auth/AuthRepository.swift` + `Packages/Domain/Sources/Domain/Auth/AuthRepositoryProtocol.swift` |
| `Githubgenics/Helper/CoreData/Githubgenics.xcdatamodeld` | `Packages/StorageKit/Sources/StorageKit/Resources/Githubgenics.xcdatamodeld` (exact schema preserved) |
| `Githubgenics/Helper/CoreData/GitEntities.swift` | `Packages/StorageKit/Sources/StorageKit/CoreDataEntity.swift` |
| `Githubgenics/Helper/CoreData/LastSearch+CoreDataClass.swift` | `Packages/StorageKit/Sources/StorageKit/ManagedObjects/LastSearch+CoreDataClass.swift` |
| `Githubgenics/Helper/CoreData/LastSearch+CoreDataProperties.swift` | `Packages/StorageKit/Sources/StorageKit/ManagedObjects/LastSearch+CoreDataProperties.swift` |
| `Githubgenics/Helper/CoreData/SavedRepositories+CoreDataClass.swift` | `Packages/StorageKit/Sources/StorageKit/ManagedObjects/SavedRepositories+CoreDataClass.swift` |
| `Githubgenics/Helper/CoreData/SavedRepositories+CoreDataProperties copy.swift` | Rename & move to `Packages/StorageKit/Sources/StorageKit/ManagedObjects/SavedRepositories+CoreDataProperties.swift` |
| `Githubgenics/Helper/CoreData/SearchHistory+CoreDataClass.swift` | `Packages/StorageKit/Sources/StorageKit/ManagedObjects/SearchHistory+CoreDataClass.swift` |
| `Githubgenics/Helper/CoreData/SearchHistory+CoreDataProperties.swift` | `Packages/StorageKit/Sources/StorageKit/ManagedObjects/SearchHistory+CoreDataProperties.swift` |
| `Githubgenics/Helper/CoreData/UsersDataBase+CoreDataClass copy.swift` | Rename & move to `Packages/StorageKit/Sources/StorageKit/ManagedObjects/UsersDataBase+CoreDataClass.swift` |
| `Githubgenics/Helper/CoreData/UsersDataBase+CoreDataProperties copy.swift` | Rename & move to `Packages/StorageKit/Sources/StorageKit/ManagedObjects/UsersDataBase+CoreDataProperties.swift` |
| `Githubgenics/Helper/CoreData/g.swift` | Remove (uncompiled dead file) |
| `Githubgenics/Helper/CoreData/New Folder With Items/UserData+CoreDataClass.swift` | Remove (uncompiled dead file) |
| `Githubgenics/Helper/CoreData/New Folder With Items/UserData+CoreDataProperties.swift` | Remove (uncompiled dead file) |
| `Githubgenics/Helper/CoreData/SavedRepositories+CoreDataClass copy.swift` | Remove (uncompiled duplicate) |
| `Githubgenics/Helper/CoreData/SavedRepositories+CoreDataProperties.swift` | Remove (uncompiled obsolete schema) |
| `Githubgenics/Helper/Mangers/DataBaseManger.swift` | `Packages/StorageKit/Sources/StorageKit/CoreDataStack.swift` + `Packages/DataLayer/Sources/DataLayer/Bookmarks/` |
| `Githubgenics/Helper/Mangers/HapticsManger.swift` | `Packages/AppFoundation/Sources/AppFoundation/HapticsService.swift` |
| `Githubgenics/Helper/Mangers/CellDelegate.swift` | Replaced by SwiftUI action closures in Step 19 |
| `Githubgenics/Helper/Localization/GitLocalization.swift` | `Packages/AppResources/Sources/AppResources/L10n.swift` |
| `Githubgenics/Helper/Localization/en.lproj/Localizable.strings` | Migrated into `Packages/AppResources/Sources/AppResources/Resources/Localizable.xcstrings` |
| `Githubgenics/Helper/Localization/ar.lproj/Localizable.strings` | Migrated into `Packages/AppResources/Sources/AppResources/Resources/Localizable.xcstrings` |
| `Githubgenics/Helper/NetworkLayer/RequestRouter/RequestRouter .swift` | `Packages/DataLayer/Sources/DataLayer/Network/GitHubRouter.swift` (fix trailing space in filename) |
| `Githubgenics/Helper/NetworkLayer/RequestHandler/NetworkingManger.swift` | `Packages/NetworkKit/Sources/NetworkKit/NetworkClient.swift` |
| `Githubgenics/Helper/NetworkLayer/RequestHandler/RequestInterceptor.swift` | `Packages/DataLayer/Sources/DataLayer/Network/GitHubAuthInterceptor.swift` + `Packages/NetworkKit/Sources/NetworkKit/RetryPolicy.swift` |
| `Githubgenics/Helper/NetworkLayer/RequestHandler/EventMonitor.swift` | `Packages/NetworkKit/Sources/NetworkKit/NetworkLogger.swift` (`os.Logger`, redacted) |
| `Githubgenics/Helper/NetworkLayer/ErrorHndler/APIError.swift` | `Packages/NetworkKit/Sources/NetworkKit/NetworkError.swift` + `Packages/Domain/Sources/Domain/Common/AppError.swift` |
| `Githubgenics/Helper/NetworkLayer/ErrorHndler/ErrorCode.swift` | Consolidated into `NetworkError` / `AppError` |
| `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetworkMonitor.swift` | `Packages/NetworkKit/Sources/NetworkKit/NetworkObserver.swift` |
| `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift` | Replaced by `NetworkObserver` + Presentation offline alert banner/modifier |
| `Githubgenics/Helper/CommonViews/CommonViews.swift` | Split: shared state/loading/empty UI -> `Packages/DesignSystem`; auth check -> `Domain`; removed after Step 19 |
| `Githubgenics/Helper/CommonViews/CustomViews.swift` | Replaced by coordinator-presented alerts in `Packages/Presentation` |
| `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift` & `.xib` | Remove (unused dead code from another app) or replace with `DesignSystem` `AppMessage` |
| `Githubgenics/Helper/Extensions/TableViewExtension.swift` | Kept safely until Step 19, then removed when UIKit tables migrate to SwiftUI |
| `Githubgenics/Helper/Extensions/ViewExtension.swift` | Removed once UIKit frame helpers are no longer needed |

### Navigation
| Current Path | New Place / Disposition |
|---|---|
| `Githubgenics/Navigation/AppCordinator.swift` | Replaced by `Packages/CoordinatorKit` + `Githubgenics/Navigation/SceneCoordinator.swift` |
| `Githubgenics/Navigation/HomeCordinator.swift` | `Packages/Presentation/Sources/Presentation/Home/HomeCoordinator.swift` + `HomeRoute.swift` + `Githubgenics/Modules/Home/HomeFlowView.swift` |
| `Githubgenics/Navigation/ProfileCordinator.swift` | `Packages/Presentation/Sources/Presentation/Profile/ProfileCoordinator.swift` + `ProfileRoute.swift` + `Githubgenics/Modules/Profile/ProfileFlowView.swift` |

### Modules — Authentication
| Current Path | New Place / Disposition |
|---|---|
| `Githubgenics/Modules/Authentication Module/SplashModule/ViewController/SplashViewController.swift` | `Packages/Presentation/Sources/Presentation/Auth/SplashView.swift` + `SplashViewModel.swift` |
| `Githubgenics/Modules/Authentication Module/LoginModule/ViewController/LoginViewController.swift` | `Packages/Presentation/Sources/Presentation/Auth/LoginView.swift` |
| `Githubgenics/Modules/Authentication Module/LoginModule/ViewModel/LoginViewModel.swift` | `Packages/Presentation/Sources/Presentation/Auth/LoginViewModel.swift` + `Packages/Domain/Sources/Domain/Auth/SignInUseCase.swift` |
| `Githubgenics/Modules/Authentication Module/LoginModule/View/LoginView.storyboard` | Removed in Step 19 |

### Modules — Tabbar (TabBar, Home, Explore, Bookmarks, Profile)
| Current Path | New Place / Disposition |
|---|---|
| `Githubgenics/Modules/Tabbar Modules/TabBar/ViewController/TabBarViewController.swift` | `Githubgenics/App/AppTabView.swift` + `Githubgenics/Navigation/AppTab.swift` |
| `Githubgenics/Modules/Tabbar Modules/TabBar/View/TabBarViews.storyboard` | Removed in Step 19 |
| `Githubgenics/Modules/Tabbar Modules/Home/ViewController/HomeViewController.swift` & `HVC Table.swift` | `Packages/Presentation/Sources/Presentation/Home/HomeView.swift` |
| `Githubgenics/Modules/Tabbar Modules/Home/ViewModel/HomeViewModel.swift` | `Packages/Presentation/Sources/Presentation/Home/HomeViewModel.swift` + `Packages/Domain/Sources/Domain/SearchHistory/` |
| `Githubgenics/Modules/Tabbar Modules/Home/Cells/HomeTableViewCell.swift`, `SearchHstoryCell.swift`, `SearchOptionsCell.swift` | `Packages/Presentation/Sources/Presentation/Home/Components/` + `Packages/DesignSystem` |
| `Githubgenics/Modules/Tabbar Modules/Explore/ViewController/ExploreViewController.swift` | `Packages/Presentation/Sources/Presentation/Explore/ExploreView.swift` |
| `Githubgenics/Modules/Tabbar Modules/Explore/ViewModel/ExploreViewModel.swift` | `Packages/Presentation/Sources/Presentation/Explore/ExploreViewModel.swift` + `Packages/Domain/Sources/Domain/Explore/` |
| `Githubgenics/Modules/Tabbar Modules/Explore/Cell/TableViewCell.swift`, `ExploreCollectionViewCell.swift`, `.xib` | `Packages/Presentation/Sources/Presentation/Explore/Components/ExploreRepositoryCard.swift` (`.xib` removed) |
| `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewController/BookmarksViewController.swift` & `BVC TableView.swift` | `Packages/Presentation/Sources/Presentation/Bookmarks/BookmarksView.swift` |
| `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewModel/BookmarksViewModel.swift` | `Packages/Presentation/Sources/Presentation/Bookmarks/BookmarksViewModel.swift` + `Packages/Domain/Sources/Domain/Bookmarks/` + `Packages/DataLayer/Sources/DataLayer/Bookmarks/` |
| `Githubgenics/Modules/Tabbar Modules/Profile/Model/PrivateUser.swift` | `Packages/Domain/Sources/Domain/Profile/UserProfile.swift` + `Packages/DataLayer/Sources/DataLayer/Profile/UserProfileDTO.swift` |
| `Githubgenics/Modules/Tabbar Modules/Profile/Cell/ProfileViewModel.swift` | `Packages/Presentation/Sources/Presentation/Profile/ProfileViewModel.swift` + `Packages/Domain/Sources/Domain/Profile/` |
| `Githubgenics/Modules/Tabbar Modules/Profile/ViewController/ProfileViewController.swift` | `Packages/Presentation/Sources/Presentation/Profile/ProfileView.swift` |
| `Githubgenics/Modules/Tabbar Modules/Profile/ViewModel/ProfileTableViewCell.swift` | `Packages/Presentation/Sources/Presentation/Profile/Components/ProfileRowView.swift` |
| `Githubgenics/Modules/Tabbar Modules/Profile/PrivateProfileViews/RepositoriesView/...` (VC, `PRVC TableView`, VM, `Repos.storyboard`) | `Packages/Presentation/Sources/Presentation/Repositories/RepositoryListView.swift` + `PrivateReposViewModel.swift` + `Domain/Repositories/` |
| `Githubgenics/Modules/Tabbar Modules/Profile/PrivateProfileViews/StarredView/...` (VC, `PSVC TableView`, VM, `Starred.storyboard`) | `Packages/Presentation/Sources/Presentation/Repositories/StarredReposView.swift` + `PrivateStarredViewModel.swift` + `Domain/Repositories/` |
| `Githubgenics/Modules/Tabbar Modules/Profile/PrivateProfileViews/OrganizationsView/...` (VC, `POVC TableView`, VM, `Orgs.storyboard`) | `Packages/Presentation/Sources/Presentation/Organizations/OrganizationsView.swift` + `PrivateOrgsViewModel.swift` + `Domain/Organizations/` |

### Modules — Settings
| Current Path | New Place / Disposition |
|---|---|
| `Githubgenics/Modules/SettingsModule/ViewController/SettingsViewController.swift`, `SVC TableView.swift`, `SVC Header.swift` | `Packages/Presentation/Sources/Presentation/Settings/SettingsView.swift` + `SettingsHeaderView.swift` + `SettingsViewModel.swift` |
| `Githubgenics/Modules/SettingsModule/CustomCells/DarkModeCell.swift`, `LanguageCell.swift`, `SignOutCell.swift` | Composed into `SettingsView` + `DesignSystem` rows + `Packages/Domain/Sources/Domain/Settings/` |
| `Githubgenics/Modules/SettingsModule/View/Settings.storyboard` | Removed in Step 19 |

### Modules — Main Modules (Users, Public Profile, Repositories, Commits, Issues, GitHub Web)
| Current Path | New Place / Disposition |
|---|---|
| `Githubgenics/Modules/Main Modules/Users/UsersList/Model/Users.swift` | `Packages/Domain/Sources/Domain/Users/GitHubUser.swift` + `Packages/DataLayer/Sources/DataLayer/Users/UserDTO.swift` |
| `Githubgenics/Modules/Main Modules/Users/UsersList/ViewModel/UsersViewModel.swift` | `Packages/Presentation/Sources/Presentation/Users/UsersViewModel.swift` + `Packages/Domain/Sources/Domain/Users/` |
| `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UsersViewController.swift`, `UVC TableView.swift` | `Packages/Presentation/Sources/Presentation/Users/UsersView.swift` |
| `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/...` (`UsersTableViewCell`, `SearchHistoryCell`, `LastSearchCollection`, `.xib`s) | `Packages/Presentation/Sources/Presentation/Users/Components/` (`.xib`s & `Users.storyboard` removed in Step 19) |
| `Githubgenics/Modules/Main Modules/Users/UsersProfile/ViewController/PublicUserProfileViewController.swift`, `PfUVC TableView.swift`, `PublicProfileView.storyboard` | `Packages/Presentation/Sources/Presentation/Profile/PublicProfileView.swift` + `PublicProfileViewModel.swift` |
| `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/Model/Repository.swift` | `Packages/Domain/Sources/Domain/Repositories/Repository.swift` + `Packages/DataLayer/Sources/DataLayer/Repositories/RepositoryDTO.swift` |
| `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/...` & `ViewModel/...` | `Packages/Presentation/Sources/Presentation/Repositories/PublicReposViewModel.swift` (shared `RepositoryListView`) |
| `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/...` | `Packages/Presentation/Sources/Presentation/Repositories/PublicStarredViewModel.swift` (shared `RepositoryListView`) |
| `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Organization/...` (`Orgs.swift`, `OrgsViewModel`, `PublicOrgsViewController`, `OVC TableView`, `OrgsTableViewCell`) | `Packages/Domain/Sources/Domain/Organizations/Organization.swift` + `Packages/DataLayer/Sources/DataLayer/Organizations/OrganizationDTO.swift` + `Packages/Presentation/Sources/Presentation/Organizations/` |
| `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/...` (VC, `RVC SearchBar`, `RVC TableView`, `ReposViewModel`, `ReposTableViewCell` + `.xib`, `ReposView.storyboard`) | `Packages/Presentation/Sources/Presentation/Repositories/RepositoriesSearchView.swift` + `RepositoriesViewModel.swift` + `RepositoryRowView.swift` |
| `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/Model/Commits.swift` | `Packages/Domain/Sources/Domain/Commits/Commit.swift` + `Packages/DataLayer/Sources/DataLayer/Commits/CommitDTO.swift` |
| `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/...` (VC, `CM TableView`, `CommitsViewModel`, `CommitsCell` + `.xib`, `CommitsView.storyboard`) | `Packages/Presentation/Sources/Presentation/Commits/CommitsView.swift` + `CommitsViewModel.swift` + `CommitRowView.swift` |
| `Githubgenics/Modules/Main Modules/Issues/Model/Issues.swift` | `Packages/Domain/Sources/Domain/Issues/Issue.swift` + `Packages/DataLayer/Sources/DataLayer/Issues/IssueDTO.swift` |
| `Githubgenics/Modules/Main Modules/Issues/...` (VC, `ISS Searchbar`, `ISS TableView`, `IssuesViewModel`, `IssuesTableViewCell`, `Issues.storyboard`) | `Packages/Presentation/Sources/Presentation/Issues/IssuesView.swift` + `IssuesViewModel.swift` + `IssueRowView.swift` |
| `Githubgenics/Modules/Main Modules/GithubWebView/ViewController/GithubViewController.swift` | `Packages/Presentation/Sources/Presentation/GitHubWeb/GitHubWebView.swift` (`WKWebView` wrapped in `UIViewRepresentable`) |

---

## 7. Corrections to `Enhance/FINDINGS.md`

1. **Swift file count**: Disk has 117 Swift files (6,534 lines vs. 6,651 reported), of which **112 are compiled** in `Githubgenics.xcodeproj` (5 Core Data Swift files are uncompiled dead/duplicate files).
2. **View controller count**: `FINDINGS.md` reported **4** view controllers because its regex only matched direct `UIViewController` / `UITableViewController` / `UITabBarController` subclasses (`CommonViews`, `HeaderView`, `SettingsViewController`, `TabBarViewController`), missing all **18** subclasses of `CommonViews`. Actual count is **22** `UIViewController`-derived classes (21 screens + 1 base class `CommonViews`).
3. **"Screens made with view controllers (21)"**: Lists `UITableViewCell`, `UICollectionViewCell`, and `CustomFailScreen: UIView` subclasses rather than view controllers.
4. **Colors in asset catalogs**: `FINDINGS.md` reported **9**; `Assets.xcassets` actually has **10** `.colorset` folders (`AccentColor` has an empty color definition and was missed).
5. **Hardcoded secrets**: `FINDINGS.md` flagged only `Constants.swift:10` (`clientSecret`), whereas line 9 also hardcodes `clientID` (both `<redacted>`).
6. **Unused pods & dead code**: `RxSwift` is only an unused `import` in `HomeCordinator.swift`; `SkeletonView`, `SnapKit`, and `RxCocoa` have 0 Swift imports (`SkeletonView` only appears in 5 storyboard/XIB `isSkeletonable` attributes). `CustomFailScreen`, `APIError`, `ErrorCode`, `AppDeepLinks`, `LoginViewModel`, `ExploreViewModel`, and `GitNetworkMonitor` are compiled but unused.
7. **External images**: `images/1.png` and `images/2.png` are unreferenced JFIF JPEG files with `.png` extensions outside the project.

---

## 8. Existing Bugs Observed (Logged for Future Steps — Not Fixed Here)

- `GithubViewController`: nav bar back/forward buttons call `@objc func goBack(_ recognizer: UISwipeGestureRecognizer)` / `goForward(...)`, which crashes when tapped because sender is `UIBarButtonItem`, not `UISwipeGestureRecognizer`.
- `LoginViewController.handlesignin(success: false)`: constructs error `UIAlertController` without calling `present(...)`.
- `UsersViewController` (`Users.storyboard`): `recentSearchTable.delegate` is wired to `tableView` instead of `UsersViewController`; `LastSearch` collection implements `didDeselectItemAt` instead of `didSelectItemAt`; live search appends instead of replacing results.
- `PublicUserProfileViewController` and `PublicReposViewController` collide on the same `UserDefaults.standard` key (`passedUser.userName`) with different types (`String` vs archived `Data`).
- `PublicReposViewController` & `PublicStarredViewController`: star button inserts `SavedRepositories` without calling `context.save()`.
- `BookmarksViewController`: tapping a bookmarked repo passes Bookmarks' own `tableView`/`view` to `CommitsViewModel.renderCachedReposCommits`, while `CommitsViewController.viewDidLoad` returns early because `repository` is `nil`.
- `Explore/TableViewCell`: fires 3 API requests (`Swift`, `Dart`, `Java`) on `awakeFromNib()` but only displays `Swift`; adds a new `UIVisualEffectView` on every cell reuse; bookmark button is a no-op.
- `ProfileViewController` and `HeaderView`: call `GET /user` in `viewDidLoad` even in Guest Mode.
- `CommonViews.refreshTable`: pull-to-refresh only stops spinning and triggers haptics; no screen reloads data.
- `GitNetwrokReachability.dismissOfflineAlert()`: dismisses any presented VC on `rootViewController` whenever connectivity returns.
- `RequestIntercptor`: injects `Authorization` header on OAuth token exchange if a stale token exists, and retries `POST` requests up to 5 times on 5xx.
- `HapticsManger.selectionVibrate(for:)`: ignores its `type` parameter and always fires `.medium`.
