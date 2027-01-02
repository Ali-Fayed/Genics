# What the code looks like

Counted by a program that only looks at words, so some of it can be wrong. Check a place before you change it.

- Swift: 117 files, 6651 lines. Objective-C: 0 files
- SwiftUI in 0 files, UIKit in 83, AppKit in 0. View controllers: 4. Storyboards and XIBs: 19
- SwiftLint: no. Files with build settings: 0. Privacy manifest: no
- Test files: 0
- Colours in asset catalogs: 9, pictures: 19. App icon: yes, without a dark version. Dark mode: not switched off
- Permissions it asks for: PhotoLibraryAdd
- Libraries and modules used most: Alamofire, CoreData, JGProgressHUD, Kingfisher, SafariServices, SwiftyJSON
- It uses CocoaPods. Open the workspace. The plan replaces it, see `PODS.md`

## Possible keys or passwords in the code

1 in 1 files.

- `Githubgenics/Helper/Authentication/TokenManger/Constants.swift:10`: 1

## Private data in logs

3 in 1 files.

- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 3, line 31, 39, 48

## Values used without checking

58 in 24 files.

- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UVC TableView.swift`: 8, line 43, 161, 168, 169, 170, 177, 178, 179
- `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewController/BVC TableView.swift`: 6, line 44, 47, 135, 141, 148, 154
- `Githubgenics/Modules/Tabbar Modules/Explore/Cell/TableViewCell.swift`: 6, line 69, 70, 72, 73, 75, 76
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UsersViewController.swift`: 4, line 170, 171, 176, 176
- `Githubgenics/Modules/Tabbar Modules/Home/ViewController/HVC Table.swift`: 4, line 57, 70, 84, 178
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewController/RVC TableView.swift`: 3, line 29, 70, 77
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/PRRVC TableView.swift`: 3, line 25, 39, 81
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PUVC TableView.swift`: 3, line 24, 43, 81
- `Githubgenics/Modules/Authentication Module/LoginModule/ViewController/LoginViewController.swift`: 2, line 53, 59
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/PublicReposViewController.swift`: 2, line 49, 61
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PublicStarredViewController.swift`: 2, line 49, 61
- `Githubgenics/Modules/SettingsModule/ViewController/SVC TableView.swift`: 2, line 105, 109

## Types that are forced

22 in 16 files.

- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewModel/UsersViewModel.swift`: 4, line 19, 103, 111, 130
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewModel/ReposViewModel.swift`: 2, line 17, 107
- `Githubgenics/Modules/Tabbar Modules/Home/ViewModel/HomeViewModel.swift`: 2, line 16, 74
- `Githubgenics/Modules/Tabbar Modules/Profile/Cell/ProfileViewModel.swift`: 2, line 18, 92
- `Githubgenics/Helper/CommonViews/CommonViews.swift`: 1, line 14
- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift`: 1, line 28
- `Githubgenics/Helper/Mangers/DataBaseManger.swift`: 1, line 14
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.swift`: 1, line 19
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/PublicReposViewController.swift`: 1, line 51
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewModel/PublicReposViewModel.swift`: 1, line 19
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PUVC TableView.swift`: 1, line 57
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PublicStarredViewController.swift`: 1, line 51

## Places that stop the app

3 in 2 files.

- `Githubgenics/AppDelegate/AppDelegate.swift`: 2, line 47, 62
- `Githubgenics/Helper/Extensions/TableViewExtension.swift`: 1, line 20

## Errors that disappear

27 in 10 files.

- `Githubgenics/Helper/NetworkLayer/ErrorHndler/APIError.swift`: 11, line 29, 30, 31, 32, 54, 55, 56, 57 and more
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/Model/Repository.swift`: 3, line 41, 42, 43
- `Githubgenics/Helper/Mangers/DataBaseManger.swift`: 2, line 22, 31
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UVC TableView.swift`: 2, line 168, 177
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/PublicReposViewController.swift`: 2, line 52, 63
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PublicStarredViewController.swift`: 2, line 52, 63
- `Githubgenics/Modules/SettingsModule/ViewController/SVC TableView.swift`: 2, line 78, 95
- `Githubgenics/Helper/NetworkLayer/RequestHandler/EventMonitor.swift`: 1, line 22
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewModel/UsersViewModel.swift`: 1, line 93
- `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewModel/BookmarksViewModel.swift`: 1, line 128

## Leftover print lines

11 in 7 files.

- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 3, line 31, 39, 48
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 2, line 45, 60
- `Githubgenics/Helper/NetworkLayer/RequestHandler/EventMonitor.swift`: 2, line 15, 23
- `Githubgenics/AppDelegate/AppDelegate.swift`: 1, line 19
- `Githubgenics/Modules/SettingsModule/ViewController/SVC Header.swift`: 1, line 29
- `Githubgenics/Modules/SettingsModule/ViewController/SVC TableView.swift`: 1, line 118
- `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewModel/BookmarksViewModel.swift`: 1, line 65

## Slow work on the screen’s thread

2 in 1 files.

- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UVC TableView.swift`: 2, line 168, 177

## Files with multiple types

8 in 8 files.

- `Githubgenics/Helper/Authentication/KeyChain/GitSecureStoreQueryable.swift`: 1, line 14
- `Githubgenics/Helper/Localization/GitLocalization.swift`: 1, line 94
- `Githubgenics/Helper/NetworkLayer/ErrorHndler/APIError.swift`: 1, line 35
- `Githubgenics/Modules/Main Modules/Issues/Model/Issues.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/Users/UsersList/Model/Users.swift`: 1, line 12
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/Model/Repository.swift`: 1, line 13
- `Githubgenics/Modules/Tabbar Modules/Profile/Cell/ProfileViewModel.swift`: 1, line 97
- `Githubgenics/Navigation/AppCordinator.swift`: 1, line 14

## Objects shared by everything

7 in 7 files.

- `Githubgenics/Helper/Authentication/TokenManger/TokenManager.swift`: 1, line 11
- `Githubgenics/Helper/CommonViews/CustomViews.swift`: 1, line 11
- `Githubgenics/Helper/Mangers/DataBaseManger.swift`: 1, line 13
- `Githubgenics/Helper/Mangers/HapticsManger.swift`: 1, line 11
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetworkMonitor.swift`: 1, line 14
- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 1, line 13
- `Githubgenics/Helper/NetworkLayer/RequestHandler/NetworkingManger.swift`: 1, line 12

## Manual Xcode groups instead of folders

120 in 1 files.

- `Githubgenics.xcodeproj/project.pbxproj`: 120

## Pictures outside an asset catalog

2 in 2 files.

- `images/1.png`: 1
- `images/2.png`: 1

## Colours that stay the same in dark mode

4 in 3 files.

- `Githubgenics/Modules/SettingsModule/CustomCells/DarkModeCell.swift`: 2, line 23, 33
- `Githubgenics/Helper/CommonViews/CommonViews.swift`: 1, line 22
- `Githubgenics/Modules/Authentication Module/LoginModule/ViewController/LoginViewController.swift`: 1, line 75

## Old ways to wait for work

42 in 24 files.

- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewController/RVC SearchBar.swift`: 4, line 23, 37, 59, 70
- `Githubgenics/Modules/Main Modules/Issues/ViewModel/IssuesViewModel.swift`: 3, line 29, 46, 61
- `Githubgenics/Modules/Tabbar Modules/Home/ViewController/HomeViewController.swift`: 3, line 58, 84, 95
- `Githubgenics/Helper/Mangers/HapticsManger.swift`: 2, line 16, 24
- `Githubgenics/Helper/NetworkLayer/RequestHandler/NetworkingManger.swift`: 2, line 21, 22
- `Githubgenics/Modules/Main Modules/Issues/ViewController/ISS Searchbar.swift`: 2, line 19, 46
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UsersViewController.swift`: 2, line 102, 140
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewModel/UsersViewModel.swift`: 2, line 43, 79
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewModel/PublicReposViewModel.swift`: 2, line 38, 65
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewModel/PublicStarredViewModel.swift`: 2, line 37, 65
- `Githubgenics/Modules/SettingsModule/ViewController/SVC TableView.swift`: 2, line 74, 92
- `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewController/BookmarksViewController.swift`: 2, line 68, 87

## Texts written in screens

6 in 4 files.

- `Githubgenics/Modules/Tabbar Modules/Explore/ViewController/ExploreViewController.swift`: 2, line 77, 80
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/HomeTableViewCell.swift`: 2, line 25, 26
- `Githubgenics/Modules/SettingsModule/ViewController/SVC Header.swift`: 1, line 22
- `Githubgenics/Modules/Tabbar Modules/Profile/Cell/ProfileViewModel.swift`: 1, line 63

## Other texts in quotes

40 in 23 files.

- `Githubgenics/Helper/NetworkLayer/NetworkReachability/NetwrokReachability.swift`: 4, line 16, 17, 27, 28
- `Githubgenics/Modules/Main Modules/Issues/ViewModel/IssuesViewModel.swift`: 4, line 34, 51, 71, 99
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/ViewModel/CommitsViewModel.swift`: 3, line 41, 61, 88
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewModel/ReposViewModel.swift`: 3, line 35, 51, 90
- `Githubgenics/Modules/Tabbar Modules/Explore/Cell/TableViewCell.swift`: 3, line 27, 36, 45
- `Githubgenics/Helper/Authentication/KeyChain/GitSecureStoreError.swift`: 2, line 22, 24
- `Githubgenics/Modules/Authentication Module/LoginModule/ViewController/LoginViewController.swift`: 2, line 127, 128
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewModel/PublicReposViewModel.swift`: 2, line 50, 75
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewModel/PublicStarredViewModel.swift`: 2, line 50, 75
- `Githubgenics/Modules/Tabbar Modules/Profile/PrivateProfileViews/RepositoriesView/ViewModel/PrivateReposViewModel.swift`: 2, line 37, 57
- `Githubgenics/AppDelegate/AppDelegate.swift`: 1, line 33
- `Githubgenics/Helper/Authentication/KeyChain/GitSecureStore.swift`: 1, line 93

## Picture and symbol names in quotes

28 in 11 files.

- `Githubgenics/Modules/Tabbar Modules/Bookmarks/ViewController/BVC TableView.swift`: 6, line 100, 105, 112, 117, 139, 152
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/ViewController/RVC TableView.swift`: 4, line 46, 52, 58, 75
- `Githubgenics/Modules/Main Modules/Users/UsersList/ViewController/UVC TableView.swift`: 4, line 88, 93, 98, 103
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Repositories/ViewController/PRRVC TableView.swift`: 3, line 51, 58, 64
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Starred/ViewController/PUVC TableView.swift`: 3, line 55, 62, 68
- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift`: 2, line 62, 65
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/ViewController/PublicUserProfileViewController.swift`: 2, line 32, 36
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.swift`: 1, line 28
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/SearchHistoryCell/SearchHistoryCell.swift`: 1, line 25
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/HomeTableViewCell.swift`: 1, line 27
- `Githubgenics/Modules/Tabbar Modules/Home/Cells/SearchHstoryCell.swift`: 1, line 13

## Legacy .strings / .stringsdict files

3 in 3 files.

- `Githubgenics/Helper/Localization/ar.lproj/Localizable.strings`: 1
- `Githubgenics/Helper/Localization/en.lproj/Localizable.strings`: 1
- `Githubgenics/View/ar.lproj/LaunchScreen.strings`: 1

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

21 in 21 files.

- `Githubgenics/Helper/CommonViews/CommonViews.swift`: 1, line 11
- `Githubgenics/Helper/CommonViews/CustomFailScreen/CustomFailScreen.swift`: 1, line 10
- `Githubgenics/Modules/Main Modules/Issues/Cell/IssuesTableViewCell.swift`: 1, line 10
- `Githubgenics/Modules/Main Modules/RepositoriesList/CommitsList/CustomCells/CommitsCell.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/RepositoriesList/RepositoriesList/Cells/ReposTableViewCell.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/LastSearchCell/LastSearchCollection.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/SearchHistoryCell/SearchHistoryCell.swift`: 1, line 10
- `Githubgenics/Modules/Main Modules/Users/UsersList/Cells/UserCell/UsersTableViewCell.swift`: 1, line 11
- `Githubgenics/Modules/Main Modules/Users/UsersProfile/PublicProfileDataViews/Organization/CustomCell/OrgsTableViewCell.swift`: 1, line 10
- `Githubgenics/Modules/SettingsModule/CustomCells/DarkModeCell.swift`: 1, line 10
- `Githubgenics/Modules/SettingsModule/CustomCells/LanguageCell.swift`: 1, line 10
- `Githubgenics/Modules/SettingsModule/CustomCells/SignOutCell.swift`: 1, line 10

## Fixed sizes

1 in 1 files.

- `Githubgenics/AppDelegate/AppDelegate.swift`: 1, line 16
