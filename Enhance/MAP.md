# Genics — Application Map

## 1. What the App Does

**Genics** (currently target `Githubgenics`, bundle ID `comm.product.Genics`) is an iOS GitHub client for iOS 17.0+ supporting English (`en`) and Arabic (`ar`, RTL).

Core capabilities:
- **Authentication**: GitHub OAuth sign-in via `ASWebAuthenticationSession` (with state validation), token exchange, Keychain storage, and server-side token revocation on sign-out.
- **Home**: Quick-access dashboard for Repositories, Users, Issues, and Commits search, plus recent search history and search options.
- **Explore**: Browse trending/featured GitHub organizations and repositories.
- **Bookmarks**: Locally saved GitHub users and repositories (Core Data) with search and swipe-to-delete.
- **Profile**: Authenticated user's GitHub profile, private/public repositories, starred repositories, and organizations.
- **Search & Detail Flows**:
  - Users search, user list, and public user profile (repositories, starred, organizations, followers/following).
  - Repositories search and repository commits list.
  - Issues search.
  - In-app GitHub web viewer (`GithubViewController`, restricted to HTTPS GitHub hosts, blocking web sign-in pages).
- **Settings**: Light/Dark appearance toggle, language selection (`en`/`ar`), and sign-out.

## 2. Screens and How They Open

| Screen | Current File(s) | Opened From | Target Destination |
|---|---|---|---|
| Splash | `Modules/Authentication Module/SplashModule/ViewController/SplashViewController.swift` | App launch (`Main.storyboard`) | `Packages/Presentation/Sources/Presentation/Auth/` |
| Login | `Modules/Authentication Module/LoginModule/` | Splash (when unauthenticated) or Settings (after sign-out) | `Packages/Presentation/Sources/Presentation/Auth/` |
| Tab Bar | `Modules/Tabbar Modules/TabBar/` | Splash (when authenticated) or Login (on OAuth success) | `Genics/Navigation/` + SwiftUI `TabView` |
| Home | `Modules/Tabbar Modules/Home/` | Tab 1 | `Packages/Presentation/Sources/Presentation/Home/` |
| Explore | `Modules/Tabbar Modules/Explore/` | Tab 2 | `Packages/Presentation/Sources/Presentation/Explore/` |
| Bookmarks | `Modules/Tabbar Modules/Bookmarks/` | Tab 3 | `Packages/Presentation/Sources/Presentation/Bookmarks/` |
| Profile | `Modules/Tabbar Modules/Profile/` | Tab 4 | `Packages/Presentation/Sources/Presentation/Profile/` |
| Private Repos / Starred / Orgs | `Modules/Tabbar Modules/Profile/PrivateProfileViews/` | Profile rows | `Packages/Presentation/Sources/Presentation/Profile/` |
| Users List & Search | `Modules/Main Modules/Users/UsersList/` | Home → Users | `Packages/Presentation/Sources/Presentation/Users/` |
| Public User Profile | `Modules/Main Modules/Users/UsersProfile/` | Users List / Bookmarks | `Packages/Presentation/Sources/Presentation/Users/` |
| Public Repos / Starred / Orgs / Followers | `Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/` | Public User Profile | `Packages/Presentation/Sources/Presentation/Users/` |
| Repositories List & Search | `Modules/Main Modules/RepositoriesList/RepositoriesList/` | Home → Repositories | `Packages/Presentation/Sources/Presentation/Repositories/` |
| Commits List | `Modules/Main Modules/RepositoriesList/CommitsList/` | Repositories List / Home → Commits | `Packages/Presentation/Sources/Presentation/Commits/` |
| Issues List & Search | `Modules/Main Modules/Issues/` | Home → Issues | `Packages/Presentation/Sources/Presentation/Issues/` |
| GitHub Web Viewer | `Modules/Main Modules/GithubWebView/` | Any repo / issue / commit / profile link | `Packages/Presentation/Sources/Presentation/WebView/` |
| Settings | `Modules/SettingsModule/` | Home / Profile toolbar button | `Packages/Presentation/Sources/Presentation/Settings/` |

## 3. Where Data Is Saved

| Store | Identifier / Name | Contents | Keep Intact? |
|---|---|---|---|
| **Keychain** | Service: `GitHubService`, Account: `accessToken` | GitHub OAuth access token (`kSecAttrAccessibleWhenUnlockedThisDeviceOnly`) | Yes — never change service/account names |
| **Core Data** | Model: `Githubgenics` (`Githubgenics.xcdatamodeld`) | Entities: `SavedUsers`, `SavedRepositories`, `LastSearch`, `SearchHistory` | Yes — keep store & entity names |
| **UserDefaults** | Standard suite | Appearance mode, selected language, navigation archive | Yes — preserve keys |
| **Bundle / Config** | `Config/Secrets.plist` (gitignored), `Config/*.xcconfig` | OAuth `clientID` / `clientSecret`, build settings | Yes — never commit secrets |

## 4. What It Loads From Where

- **GitHub OAuth** (`https://github.com`):
  - `POST /login/oauth/access_token` (`gitAccessToken`)
- **GitHub REST API** (`https://api.github.com`):
  - `GET /user` (`gitAuthenticatedUser`)
  - `GET /user/repos` (`gitAuthenticatedUserRepositories`)
  - `GET /user/starred` (`gitAuthenticatedUserStarred`)
  - `GET /user/orgs` (`gitAuthenticatedUserOrgs`)
  - `GET /organizations` (`gitListOrgs`)
  - `GET /search/users` (`gitSearchUsers`)
  - `GET /users` (`gitUsersList`)
  - `GET /users/{user}` (`gitPublicUserInfo`)
  - `GET /search/repositories` (`gitPublicRepositories`)
  - `GET /search/issues` (`gitSearchIssues`)
  - `GET /search/commits` (`gitSearchCommits`)
  - `GET /repos/{repository}/commits` (`gitRepositoriesCommits`)
  - `GET /users/{user}/repos` (`gitPublicUsersRepositories`)
  - `GET /users/{user}/starred` (`gitPublicUsersStarred`)
  - `GET /users/{user}/orgs` (`gitPublicUsersOrgs`)
  - `GET /users/{user}/followers` (`gitPublicUserFollowers`)
  - `GET /users/{user}/following` (`gitPublicUserFollowing`)
  - `GET /repos/Ali-Fayed/Githubgenics` (`gitProjectRepo`)
  - `DELETE /applications/{client_id}/token` (sign-out token revocation)

## 5. File-to-Target Mapping

| Current Path | Target Path |
|---|---|
| `Githubgenics/AppDelegate/*` | `Genics/App/` |
| `Githubgenics/DI/AppContainer.swift` | `Genics/DI/AppContainer.swift` |
| `Githubgenics/Navigation/*` | `Genics/Navigation/` (using `CoordinatorKit`) |
| `Githubgenics/Assets/*`, `Info.plist`, `PrivacyInfo.xcprivacy` | `Genics/Resources/` and `Packages/AppResources/` |
| `Githubgenics/Helper/Authentication/KeyChain/*` | `Packages/StorageKit/Sources/StorageKit/` |
| `Githubgenics/Helper/Authentication/TokenManger/*` | `Packages/DataLayer/Sources/DataLayer/Auth/` |
| `Githubgenics/Helper/CoreData/*`, `Helper/Mangers/DataBaseManger.swift` | `Packages/DataLayer/Sources/DataLayer/Storage/` |
| `Githubgenics/Helper/NetworkLayer/*` | `Packages/NetworkKit/Sources/NetworkKit/` + `Packages/DataLayer/Sources/DataLayer/Networking/` |
| `Githubgenics/Helper/Localization/*` | `Packages/AppResources/Sources/AppResources/` (`Localizable.xcstrings`) |
| `Githubgenics/Helper/CommonViews/*`, `Helper/Extensions/*` | `Packages/DesignSystem/Sources/DesignSystem/` |
| `Githubgenics/Helper/Mangers/AppLogger.swift`, `HapticsManger.swift` | `Packages/AppFoundation/Sources/AppFoundation/` |
| `Githubgenics/Modules/*/Model/*` | `Packages/Domain/Sources/Domain/<Feature>/` (entities) + `Packages/DataLayer/Sources/DataLayer/<Feature>/` (DTOs) |
| `Githubgenics/Modules/*/ViewModel/*` | `Packages/Presentation/Sources/Presentation/<Feature>/` |
| `Githubgenics/Modules/*/ViewController/*`, `Cells/*` | `Packages/Presentation/Sources/Presentation/<Feature>/` (SwiftUI views) |
| `Githubgenics/Modules/*/View/*.storyboard`, `*.xib`, `Githubgenics/Storyboard/*` | Deleted (replaced by SwiftUI + `UILaunchScreen` in `Info.plist`) |
| `GithubgenicsTests/*` | `GenicsTests/` (and package-specific tests in `Packages/*/Tests/`) |

## 6. Corrections to `FINDINGS.md`

- **View controller count**: `FINDINGS.md` reported 4 view controllers, because its heuristic only matched direct `UIViewController` declarations on a single pattern. In reality, the app has 18+ `UIViewController` subclasses across `Authentication Module`, `Main Modules`, `SettingsModule`, and `Tabbar Modules`.
- **Possible secret in `GithubgenicsTests/GitHubModelDecodingTests.swift:17`**: This is a unit-test JSON fixture string, not a production credential (will still be reviewed and cleaned up in Step 7).
- **Local packages already present**: `Packages/` already contains 9 local Swift packages (`AppFoundation`, `AppResources`, `CoordinatorKit`, `DataLayer`, `DesignSystem`, `Domain`, `NetworkKit`, `Presentation`, `StorageKit`), though several files inside `Domain`, `DataLayer`, and `Presentation` still group multiple top-level types into single files and most legacy UIKit screens still live in `Githubgenics/Modules/`.
