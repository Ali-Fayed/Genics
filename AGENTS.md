# Githubgenics: guide for AI agents

Read this file and [STANDARDS.md](STANDARDS.md) before changing anything. They apply to every AI agent. This file is about this app, and the other one says how the code is written, tested and checked.

## The app

- **What it does:** A GitHub client for iOS to browse trending repositories, search users, repositories, commits, and issues, bookmark repositories and users locally in Core Data, and sign in with GitHub OAuth (or browse in Guest Mode).
- **Who it's for:** Developers browsing and managing GitHub repositories, users, and issues on iOS.
- **Bundle ID:** `comm.product.Genics`
- **Devices:** iPhone, iPhone Duo, iPad (`TARGETED_DEVICE_FAMILY = 1,2`), iOS 17.0 or later
- **Languages:** `en`, `ar` (main: `en`)

## Folders

| Folder | What it holds |
|---|---|
| `Config` | Build settings: `Shared.xcconfig`, `Debug.xcconfig`, `Release.xcconfig`, `Tests.xcconfig` |
| `Githubgenics/AppDelegate` | App entry point (`AppDelegate`) and `SceneDelegate` (including app-switcher privacy blur) |
| `Githubgenics/DI` | Composition root (`AppContainer`) wiring dependencies via initialiser injection |
| `Githubgenics/Modules` | UIKit feature screens (`Authentication`, `Tabbar Modules`, `Main Modules`, `SettingsModule`) |
| `Githubgenics/Assets` | `Colors.xcassets` (light & dark semantic tokens) and `Assets.xcassets` (AppIcon light/dark/tinted + feature folders) |
| `Githubgenics/Helper` | Networking (`NetworkingManger`, `GitRequestRouter`), Keychain/OAuth (`TokenManager`, `GitSecureStore`), Core Data (`DataBaseManger`), logging (`AppLogger`) |
| `Packages/Domain` | Pure Swift entities, repository/service protocols, and use cases |
| `Packages/DataLayer` | GitHub REST DTOs, mappers, and `UserDefaultsSettingsRepository` |
| `Packages/Presentation` | `@Observable` feature view models, `Codable` routes, and coordinators |
| `Packages/CoordinatorKit` | Coordinator pattern (`Coordinator`, `CoordinatorStack`, `NavigationArchive`) |
| `Packages/NetworkKit` | `URLSession`-based `NetworkClient`, `Route`, `RetryPolicy`, `NetworkError`, `NetworkObserver` |
| `Packages/StorageKit` | Keychain wrapper (`KeychainStore`) with `kSecAttrAccessibleWhenUnlockedThisDeviceOnly` + legacy migration |
| `Packages/DesignSystem` | Semantic colour/font/dimension tokens (`AppColors`, `AppFonts`, `AppDimensions`) and shared components |
| `Packages/AppResources` | String catalog (`Localizable.xcstrings` for `en`/`ar`), typed `L10n`, `AppSymbols`, and `AppImages` |
| `Packages/AppFoundation` | Shared logging (`FoundationLogger`), safe indexing, and URL validation helpers |
| `GithubgenicsTests` | App-level Swift Testing suites |

Files added to `Githubgenics` and `GithubgenicsTests` appear in Xcode automatically via synchronized folders (`PBXFileSystemSynchronizedRootGroup`). Don't edit `project.pbxproj` to add a file.

## Rules

- Swift 6 strict concurrency in all local packages (`swift-tools-version: 6.0`) and `SWIFT_STRICT_CONCURRENCY = targeted` in the app target. Use `async`/`await` and `@MainActor`, not `DispatchQueue.main.async`.
- Architecture: MVVM + Clean, with each layer in a local Swift package. `Packages/Domain` depends on no other layer; `Packages/DataLayer` depends only on `Domain`; `Packages/Presentation` depends only on `Domain` and `CoordinatorKit`, never `DataLayer`.
- Only the app target knows all layers and wires them in `Githubgenics/DI/AppContainer.swift`.
- Every user-facing string belongs in `Packages/AppResources` (`L10n` + `Localizable.xcstrings`) with both `en` and `ar` translations.
- Colours, fonts, and spacing come from `DesignSystem` (`AppColors`, `AppFonts`, `AppDimensions`) and `Colors.xcassets` (light & dark variants with ≥ 4.5:1 text contrast).
- Build settings live in `Config/*.xcconfig`, not in `project.pbxproj`.
- Never put OAuth secrets, passwords, or user tokens in code, `Config`, or Git. OAuth credentials load from git-ignored `Secrets.plist` (see `Githubgenics/Secrets.example.plist`); user tokens live in the Keychain with `kSecAttrAccessibleWhenUnlockedThisDeviceOnly`.
- No force unwraps (`!`), no `try!`, no `print()`. Use `os.Logger` (`AppLogger`), without private data.
- Ask before adding a dependency, changing the architecture, or raising the minimum iOS version.

## Check your work

```bash
# Lint, test all local packages, and run simulator unit tests
bash Enhance/build.sh

# Lint only
swiftlint lint --strict

# Test a single local package without a simulator
swift test --package-path Packages/NetworkKit
```

Add tests for new logic, including failure paths. Say what you did not test.
