# App Map — Genics (`Githubgenics`)

## 1. What the App Does
Genics is an iOS GitHub client that lets users:
- Sign in via GitHub OAuth (`ASWebAuthenticationSession`) or browse in Guest mode.
- Browse and search GitHub **Users**, **Repositories**, **Issues**, **Commits**, and **Organizations**.
- View public user profiles (repos, starred, orgs) and their own authenticated profile (private/public repos, starred, orgs).
- Bookmark users and repositories locally in Core Data, and track recent search history / last searched users.
- Open repositories, issues, and GitHub pages in-app (`SFSafariViewController` / `WKWebView`), and save user avatars to Photos.
- Switch Dark Mode, clear local history/bookmarks, open system Language settings, and Sign Out.

## 2. Screens and How They Open

| Screen | Storyboard / Class | Opens From | Opens Next |
|---|---|---|---|
| **Splash** | `Main.storyboard` / `SplashViewController` | App launch (`UIMainStoryboardFile`) | After 2s Lottie animation: `TabBarViewController` (if token in Keychain) or `LoginViewController` |
| **Login** | `LoginView.storyboard` / `LoginViewController` | `SplashViewController` or `SettingsViewController` (Sign In) | `ASWebAuthenticationSession` (GitHub OAuth) -> `TabBarViewController`; Guest alert -> `TabBarViewController`; `SFSafariViewController` (Privacy / Terms) |
| **Tab Bar** | `TabBarViews.storyboard` / `TabBarViewController` | `SplashViewController` / `LoginViewController` | 4 tabs: Home, Explore, Bookmarks, Profile |
| **Home** | `Main.storyboard` / `HomeViewController` | Tab 1 | Via `HomeCordinator`: `UsersViewController`, `RepositoriesViewController`, `IssuesViewController`, `GithubViewController` |
| **Explore** | `Main.storyboard` / `ExploreViewController` | Tab 2 | Displays 3 sections (horizontal `ExploreCollectionViewCell` carousels) |
| **Bookmarks** | `Main.storyboard` / `BookmarksViewController` | Tab 3 | `PublicUserProfileViewController`, `CommitsViewController`, or `SFSafariViewController` |
| **Profile** | `Main.storyboard` / `ProfileViewController` | Tab 4 | Via `ProfileCordinator`: `PrivateReposViewController`, `PrivateStarredViewController`, `PrivateOrgsViewController`, `SettingsViewController` |
| **Users List** | `Users.storyboard` / `UsersViewController` | `HomeCordinator` (`.users` / `.searchUsers`) | `PublicUserProfileViewController` |
| **Public User Profile** | `PublicProfileView.storyboard` / `PublicUserProfileViewController` | `UsersViewController` / `BookmarksViewController` | Via `ProfileCordinator`: `PublicReposViewController`, `PublicStarredViewController`, `PublicOrgsViewController` |
| **Public Repos / Starred / Orgs** | `Repos.storyboard`, `Starred.storyboard`, `Orgs.storyboard` | `PublicUserProfileViewController` | `CommitsViewController` / `SFSafariViewController` |
| **Private Repos / Starred / Orgs** | `Repos.storyboard`, `Starred.storyboard`, `Orgs.storyboard` | `ProfileViewController` | `CommitsViewController` / `SFSafariViewController` |
| **Repositories List** | `ReposView.storyboard` / `RepositoriesViewController` | `HomeCordinator` (`.repos` / `.searchRepos`) | `CommitsViewController` / `SFSafariViewController` |
| **Commits List** | `CommitsView.storyboard` / `CommitsViewController` | Repo selection | `SFSafariViewController` |
| **Issues List** | `Issues.storyboard` / `IssuesViewController` | `HomeCordinator` (`.issues` / `.searchIssues`) | `SFSafariViewController` |
| **GitHub Web** | `GithubViewController` (programmatic `WKWebView`) | `HomeCordinator` (`.githubWebSite`) | Loads `https://github.com` |
| **Settings** | `Settings.storyboard` / `SettingsViewController` | `ProfileViewController` | `SFSafariViewController` (Privacy/Terms), iOS Settings URL (Language), `LoginViewController` (Sign In/Out) |

## 3. Where Data Is Saved
- **Keychain** (`GitSecureStore`, service `"GitHubService"`, account `"accessToken"`): OAuth access token (`String`).
- **Core Data** (`Githubgenics.xcdatamodeld`, container `"Githubgenics"`):
  - `SavedUsers` (bookmarked users)
  - `SavedRepositories` (bookmarked repositories)
  - `LastSearch` (last searched users)
  - `SearchHistory` (recent search queries)
- **UserDefaults.standard**:
  - `"mySwitch"` (`Bool`): Dark mode preference (`DarkModeCell`).
  - Per-user / per-repo keys (`userName`, `userURL`): archived button/bookmark state (`PublicReposViewController`, `PublicStarredViewController`, `PublicUserProfileViewController`, `ReposTableViewCell`).

## 4. What It Loads From Where
- **GitHub OAuth (`https://github.com`)**: `POST /login/oauth/access_token` (`GitRequestRouter.gitAccessToken`).
- **GitHub REST API (`https://api.github.com`)** via `NetworkingManger` (Alamofire `Session` with `RequestIntercptor` & `NetworkLogger`):
  - Authenticated user: `/user`, `/user/repos`, `/user/starred`, `/user/orgs`
  - Public users & search: `/users`, `/search/users`, `/users/{user}`, `/users/{user}/repos`, `/users/{user}/starred`, `/users/{user}/orgs`, `/users/{user}/followers`, `/users/{user}/following`
  - Repositories, commits, issues, orgs: `/search/repositories`, `/repos/{repo}/commits`, `/search/commits`, `/search/issues`, `/organizations`, `/repos/Ali-Fayed/Githubgenics`
- **Images**: Loaded via `Kingfisher` (`kf.setImage`) from GitHub avatar URLs.

## 5. Corrections to `FINDINGS.md`
- **View controllers count:** `FINDINGS.md` reported `4` because it only matched direct `: UIViewController` / `UITabBarController` / `UITableViewController` declarations. In reality there are **17** view controller classes because 13 inherit from `CommonViews` (which itself subclasses `UIViewController`).
- **Photo library permission:** `NSPhotoLibraryAddUsageDescription` in `Info.plist` is actively used by `UVC TableView.swift:179` (`UIImageWriteToSavedPhotosAlbum`) to save user avatars.
- **Duplicate/stray Core Data files:** `Githubgenics/Helper/CoreData/` contains `g.swift`, `New Folder With Items/UserData+CoreData*.swift`, and `* copy.swift` files.
- **Commented-out file:** `Githubgenics/AppDelegate/AppDeepLinks.swift` is entirely commented out.

## 6. File Mapping to Target Architecture

| Current Location | Target Location |
|---|---|
| `Githubgenics/AppDelegate/AppDelegate.swift`, `SceneDelegate.swift`, `AppDeepLinks.swift` | `Genics/App/App Delegate/` & `Genics/App/GenicsApp.swift`, `AppTabView.swift`, `RootView.swift` |
| `Githubgenics/Navigation/AppCordinator.swift`, `HomeCordinator.swift`, `ProfileCordinator.swift` | `Packages/CoordinatorKit` + `Genics/Navigation/` + `Genics/Modules/*/*FlowView.swift` |
| `Githubgenics/Helper/NetworkLayer/**` | `Packages/NetworkKit/Sources/NetworkKit/` |
| `Githubgenics/Helper/Authentication/KeyChain/**`, `TokenManager.swift`, `Constants.swift`, `Githubgenics/Helper/Mangers/DataBaseManger.swift`, `Githubgenics/Helper/CoreData/**` | `Packages/StorageKit/Sources/StorageKit/` & `Packages/DataLayer/Sources/DataLayer/` |
| `Githubgenics/Helper/Mangers/HapticsManger.swift`, `CellDelegate.swift`, `Githubgenics/Helper/Extensions/**` | `Packages/AppFoundation/Sources/AppFoundation/` |
| `Githubgenics/Helper/Localization/**`, `Githubgenics/Assets/**`, `images/` | `Packages/AppResources/Sources/AppResources/` & `Genics/Resources/` |
| `Githubgenics/Helper/CommonViews/**`, shared cell styles | `Packages/DesignSystem/Sources/DesignSystem/` |
| `Githubgenics/Modules/**/Model/**`, `AccessToken.swift` | `Packages/DataLayer/Sources/DataLayer/<Feature>/DTOs/` & `Packages/Domain/Sources/Domain/<Feature>/Entities/` |
| Business logic in `ViewModel`s & repositories | `Packages/Domain/Sources/Domain/<Feature>/` (Entities, Repository protocols, UseCases) & `Packages/DataLayer/Sources/DataLayer/<Feature>/` (Repositories) |
| `Githubgenics/Modules/**/ViewController/**`, `ViewModel/**`, `Cell/**` | `Packages/Presentation/Sources/Presentation/<Feature>/` (SwiftUI Views, `@Observable` ViewModels, Routes, Coordinators) |
| All `.storyboard` and `.xib` files | Removed (replaced by SwiftUI Views + `UILaunchScreen` in `Info.plist`) |
| Project build settings | `Config/Shared.xcconfig`, `Debug.xcconfig`, `Release.xcconfig`, `Tests.xcconfig`, `UITests.xcconfig` |
