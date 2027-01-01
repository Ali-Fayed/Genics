# What the code looks like

Counted by a program that only looks at words, so some of it can be wrong. Check a place before you change it.

- Swift: 171 files, 11218 lines. Objective-C: 0 files
- SwiftUI in 1 files, UIKit in 81, AppKit in 0. View controllers: 4. Storyboards and XIBs: 19
- SwiftLint: yes. Files with build settings: 4. Privacy manifest: yes
- Test files: 15
- Colours in asset catalogs: 9, pictures: 19. App icon: yes, without a dark version. Dark mode: not switched off
- Permissions it asks for: PhotoLibraryAdd
- Libraries and modules used most: CoreData, DataLayer, Domain, Githubgenics, JGProgressHUD, Kingfisher, Network, NetworkKit, Observation, PackageDescription, Presentation, SafariServices, Security, os

## Possible keys or passwords in the code

1 in 1 files.

- `GithubgenicsTests/GitHubModelDecodingTests.swift:17`: 1

## Lists read without checking

1 in 1 files.

- `Packages/NetworkKit/Tests/NetworkKitTests/Stub.swift`: 1, line 32

## Errors that disappear

11 in 8 files.

- `Githubgenics/Helper/Authentication/TokenManger/Constants.swift`: 2, line 16, 17
- `Packages/CoordinatorKit/Sources/CoordinatorKit/NavigationArchive.swift`: 2, line 15, 20
- `Packages/StorageKit/Sources/StorageKit/KeychainStore.swift`: 2, line 89, 90
- `Githubgenics/Helper/Authentication/KeyChain/GitSecureStore.swift`: 1, line 68
- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 1, line 74
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/Model/Commits.swift`: 1, line 29
- `Packages/NetworkKit/Sources/NetworkKit/Client/NetworkError.swift`: 1, line 28
- `Packages/NetworkKit/Sources/NetworkKit/Client/ResponseDecoder.swift`: 1, line 29

## Risky work on several threads

1 in 1 files.

- `Packages/DataLayer/Sources/DataLayer/UserDefaultsSettingsRepository.swift`: 1, line 13

## Slow work on the screen’s thread

1 in 1 files.

- `Githubgenics/Helper/Authentication/TokenManger/Constants.swift`: 1, line 16

## Screens that draw too much

1 in 1 files.

- `Packages/NetworkKit/Sources/NetworkKit/Client/RetryPolicy.swift`: 1, line 66

## Objects shared by everything

7 in 7 files.

- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 1, line 14
- `Githubgenics/Helper/CommonViews/CustomViews.swift`: 1, line 21
- `Githubgenics/Helper/Mangers/DataBaseManger.swift`: 1, line 14
- `Githubgenics/Helper/Mangers/HapticsManger.swift`: 1, line 12
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetworkMonitor.swift`: 1, line 15
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 1, line 14
- `Githubgenics/Helper/NetworkLayer/RequestHandler/NetworkingManger.swift`: 1, line 13

## Pictures outside an asset catalog

2 in 2 files.

- `images/1.png`: 1
- `images/2.png`: 1

## Colours that stay the same in dark mode

4 in 3 files.

- `Githubgenics/Modules/SettingsModule/CustomCells/DarkModeCell.swift`: 2, line 24, 34
- `Githubgenics/Helper/CommonViews/CommonViews.swift`: 1, line 24
- `Githubgenics/Modules/Authentication Module/LoginModule/ViewController/LoginViewController.swift`: 1, line 78

## Old ways to wait for work

52 in 25 files.

- `Githubgenics/Helper/NetworkLayer/RequestHandler/NetworkingManger.swift`: 9, line 42, 48, 58, 67, 72, 82, 90, 96 and more
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewController/RVC SearchBar.swift`: 4, line 24, 38, 66, 77
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 3, line 22, 41, 59
- `Githubgenics/Modules/Main Modules/Issues/ViewModel/IssuesViewModel.swift`: 3, line 34, 55, 74
- `Githubgenics/Modules/Tabbar Modules/Home/ViewController/HomeViewController.swift`: 3, line 58, 85, 96
- `Githubgenics/Helper/Mangers/HapticsManger.swift`: 2, line 17, 25
- `Githubgenics/Modules/Main Modules/Issues/ViewController/ISS Searchbar.swift`: 2, line 20, 47
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UVC TableView.swift`: 2, line 192, 218
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UsersViewController.swift`: 2, line 108, 148
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewModel/UsersViewModel.swift`: 2, line 44, 80
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewModel/PublicReposViewModel.swift`: 2, line 48, 79
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewModel/PublicStarredViewModel.swift`: 2, line 42, 74

## Texts written in screens

6 in 4 files.

- `Githubgenics/Modules/Tabbar Modules/Explore/ViewController/ExploreViewController.swift`: 2, line 78, 81
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/HomeTableViewCell.swift`: 2, line 26, 27
- `Githubgenics/Modules/SettingsModule/ViewController/SVC Header.swift`: 1, line 27
- `Githubgenics/Modules/Tabbar Modules/Profile/Cell/ProfileViewModel.swift`: 1, line 68

## Other texts in quotes

75 in 35 files.

- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 6, line 18, 45, 53, 63, 88, 92
- `Githubgenics/AppDelegate/AppDelegate.swift`: 5, line 21, 37, 52, 62, 81
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 5, line 16, 20, 21, 31, 32
- `Githubgenics/Helper/Mangers/DataBaseManger.swift`: 4, line 23, 33, 45, 61
- `Githubgenics/Modules/Main Modules/Issues/ViewModel/IssuesViewModel.swift`: 4, line 39, 60, 84, 115
- `Githubgenics/Modules/SettingsModule/ViewController/SVC TableView.swift`: 4, line 78, 80, 95, 112
- `Githubgenics/Modules/Authentication Module/LoginModule/ViewController/LoginViewController.swift`: 3, line 122, 160, 161
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/ViewModel/CommitsViewModel.swift`: 3, line 46, 69, 100
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewModel/ReposViewModel.swift`: 3, line 40, 59, 102
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UVC TableView.swift`: 3, line 190, 211, 215
- `Githubgenics/Helper/Authentication/KeyChain/GitSecureStoreError.swift`: 2, line 23, 25
- `Githubgenics/Helper/NetworkLayer/RequestHandler/EventMonitor.swift`: 2, line 16, 22

## Picture and symbol names in quotes

28 in 11 files.

- `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewController/BVC TableView.swift`: 6, line 115, 120, 127, 132, 159, 178
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewController/RVC TableView.swift`: 4, line 57, 63, 69, 91
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UVC TableView.swift`: 4, line 100, 105, 110, 115
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/PRRVC TableView.swift`: 3, line 68, 74, 80
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PUVC TableView.swift`: 3, line 66, 72, 78
- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift`: 2, line 59, 62
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/ViewController/PublicUserProfileViewController.swift`: 2, line 33, 36
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.swift`: 1, line 27
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/SearchHistoryCell/SearchHistoryCell.swift`: 1, line 15
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/HomeTableViewCell.swift`: 1, line 28
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/SearchHstoryCell.swift`: 1, line 14

## Screens made with view controllers

21 in 21 files.

- `Githubgenics/Helper/CommonViews/CommonViews.swift`: 1, line 13
- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/Issues/Cell/IssuesTableViewCell.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/CustomCells/CommitsCell.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.swift`: 1, line 13
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/LastSearchCell/LastSearchCollection.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/SearchHistoryCell/SearchHistoryCell.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/UserCell/UsersTableViewCell.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Organization/CustomCell/OrgsTableViewCell.swift`: 1, line 11
- `Githubgenics/Modules/SettingsModule/CustomCells/DarkModeCell.swift`: 1, line 11
- `Githubgenics/Modules/SettingsModule/CustomCells/LanguageCell.swift`: 1, line 11
- `Githubgenics/Modules/SettingsModule/CustomCells/SignOutCell.swift`: 1, line 11

## Fixed sizes

1 in 1 files.

- `Githubgenics/AppDelegate/AppDelegate.swift`: 1, line 15
