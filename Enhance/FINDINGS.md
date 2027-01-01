# What the code looks like

Counted by a program that only looks at words, so some of it can be wrong. Check a place before you change it.

- Swift: 185 files, 12072 lines. Objective-C: 0 files
- SwiftUI in 2 files, UIKit in 85, AppKit in 0. View controllers: 4. Storyboards and XIBs: 19
- SwiftLint: yes. Files with build settings: 4. Privacy manifest: yes
- Test files: 19
- Colours in asset catalogs: 12, pictures: 21. App icon: yes, also for dark mode. Dark mode: not switched off
- Permissions it asks for: PhotoLibraryAdd
- Libraries and modules used most: CoordinatorKit, CoreData, DataLayer, DesignSystem, Domain, Githubgenics, JGProgressHUD, Kingfisher, Network, NetworkKit, Observation, PackageDescription, Presentation, SafariServices, Security, os

## Possible keys or passwords in the code

1 in 1 files.

- `GithubgenicsTests/GitHubModelDecodingTests.swift:17`: 1

## Lists read without checking

1 in 1 files.

- `Packages/NetworkKit/Tests/NetworkKitTests/Stub.swift`: 1, line 32

## Errors that disappear

13 in 10 files.

- `Githubgenics/Helper/Authentication/TokenManger/Constants.swift`: 2, line 16, 17
- `Packages/CoordinatorKit/Sources/CoordinatorKit/NavigationArchive.swift`: 2, line 15, 20
- `Packages/StorageKit/Sources/StorageKit/KeychainStore.swift`: 2, line 89, 90
- `Githubgenics/Helper/Authentication/KeyChain/GitSecureStore.swift`: 1, line 68
- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 1, line 74
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 1, line 24
- `Githubgenics/Modules/Authentication Module/SplashModule/ViewController/SplashViewController.swift`: 1, line 46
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

## Files with multiple types

23 in 23 files.

- `Packages/DataLayer/Sources/DataLayer/GitHubDTOs.swift`: 13, line 29, 34, 62, 99, 104, 115, 150, 155 and more
- `Packages/Domain/Sources/Domain/Entities.swift`: 8, line 24, 49, 82, 116, 133, 148, 161, 172
- `Packages/Domain/Sources/Domain/RepositoryProtocols.swift`: 5, line 22, 50, 70, 86, 94
- `Packages/Domain/Sources/Domain/UseCases.swift`: 4, line 28, 45, 61, 79
- `Githubgenics/Helper/NetworkLayer/RequestRouter/RequestRouter .swift`: 3, line 15, 20, 24
- `Githubgenics/Modules/Tabbar Modules/Profile/Cell/ProfileViewModel.swift`: 2, line 102, 107
- `Packages/NetworkKit/Sources/NetworkKit/Builder/RequestBuilder.swift`: 2, line 18, 39
- `Packages/Presentation/Sources/Presentation/AppRoutes.swift`: 2, line 23, 35
- `Packages/Presentation/Sources/Presentation/FeatureViewModels.swift`: 2, line 65, 97
- `Githubgenics/Helper/Authentication/KeyChain/GitSecureStoreQueryable.swift`: 1, line 15
- `Githubgenics/Helper/Localization/GitLocalization.swift`: 1, line 97
- `Githubgenics/Helper/NetworkLayer/ErrorHndler/APIError.swift`: 1, line 36

## Objects shared by everything

7 in 7 files.

- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 1, line 14
- `Githubgenics/Helper/CommonViews/CustomViews.swift`: 1, line 21
- `Githubgenics/Helper/Mangers/DataBaseManger.swift`: 1, line 14
- `Githubgenics/Helper/Mangers/HapticsManger.swift`: 1, line 13
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetworkMonitor.swift`: 1, line 15
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 1, line 15
- `Githubgenics/Helper/NetworkLayer/RequestHandler/NetworkingManger.swift`: 1, line 13

## Manual Xcode groups instead of folders

3 in 1 files.

- `Githubgenics.xcodeproj/project.pbxproj`: 3

## Fixed colours

1 in 1 files.

- `Packages/DesignSystem/Sources/DesignSystem/Tokens/AppColors.swift`: 1, line 187

## Colours that stay the same in dark mode

2 in 1 files.

- `Githubgenics/Modules/SettingsModule/CustomCells/DarkModeCell.swift`: 2, line 24, 34

## Old ways to wait for work

2 in 2 files.

- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetworkMonitor.swift`: 1, line 16
- `Githubgenics/Helper/NetworkLayer/RequestHandler/NetworkingManger.swift`: 1, line 50

## Texts written in screens

4 in 3 files.

- `Githubgenics/Modules/Tabbar Modules/Home/Cells/HomeTableViewCell.swift`: 2, line 26, 27
- `Githubgenics/Modules/SettingsModule/ViewController/SVC Header.swift`: 1, line 27
- `Githubgenics/Modules/Tabbar Modules/Profile/Cell/ProfileViewModel.swift`: 1, line 68

## Other texts in quotes

77 in 36 files.

- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 6, line 18, 45, 53, 63, 88, 92
- `Githubgenics/AppDelegate/AppDelegate.swift`: 5, line 19, 34, 49, 59, 78
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 5, line 17, 21, 22, 33, 34
- `Githubgenics/Helper/Mangers/DataBaseManger.swift`: 4, line 23, 33, 45, 61
- `Githubgenics/Modules/Main Modules/Issues/ViewModel/IssuesViewModel.swift`: 4, line 39, 60, 84, 115
- `Githubgenics/Modules/SettingsModule/ViewController/SVC TableView.swift`: 4, line 78, 80, 95, 112
- `Githubgenics/Modules/Authentication Module/LoginModule/ViewController/LoginViewController.swift`: 3, line 123, 161, 162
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
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/PRRVC TableView.swift`: 3, line 69, 75, 81
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PUVC TableView.swift`: 3, line 67, 73, 79
- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift`: 2, line 59, 62
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/ViewController/PublicUserProfileViewController.swift`: 2, line 33, 36
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.swift`: 1, line 28
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/SearchHistoryCell/SearchHistoryCell.swift`: 1, line 15
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/HomeTableViewCell.swift`: 1, line 28
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/SearchHstoryCell.swift`: 1, line 14

## Legacy .strings / .stringsdict files

2 in 2 files.

- `Githubgenics/Helper/Localization/ar.lproj/Localizable.strings`: 1
- `Githubgenics/Helper/Localization/en.lproj/Localizable.strings`: 1

## Storyboards and XIB files

19 in 19 files.

- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.xib`: 1
- `Githubgenics/Modules/Authentication Module/LoginModule/View/LoginView.storyboard`: 1
- `Githubgenics/Modules/Main Modules/Issues/View/Issues.storyboard`: 1
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/CustomCells/CommitsCell.xib`: 1
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/View/CommitsView.storyboard`: 1
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.xib`: 1
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/View/ReposView.storyboard`: 1
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/SearchHistoryCell/SearchHistoryCell.xib`: 1
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/UserCell/UsersTableViewCell.xib`: 1
- `Githubgenics/Modules/Main Modules/Users/UsersList/View/Users.storyboard`: 1
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/View/PublicProfileView.storyboard`: 1
- `Githubgenics/Modules/SettingsModule/View/Settings.storyboard`: 1

## Screens made with view controllers

23 in 23 files.

- `Githubgenics/Helper/CommonViews/CommonViews.swift`: 1, line 14
- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/Issues/Cell/IssuesTableViewCell.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/CustomCells/CommitsCell.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.swift`: 1, line 14
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/LastSearchCell/LastSearchCollection.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/SearchHistoryCell/SearchHistoryCell.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/UserCell/UsersTableViewCell.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Organization/CustomCell/OrgsTableViewCell.swift`: 1, line 11
- `Githubgenics/Modules/SettingsModule/CustomCells/DarkModeCell.swift`: 1, line 11
- `Githubgenics/Modules/SettingsModule/CustomCells/LanguageCell.swift`: 1, line 11
- `Githubgenics/Modules/SettingsModule/CustomCells/SignOutCell.swift`: 1, line 11
