This is the guide of the example app in `Reference`. Its rules show where things belong. Facts about the app come from the real code.

# Genics: guide for AI agents

Read this file and [STANDARDS.md](STANDARDS.md) before changing anything. They apply to every AI agent. This file is about this app, and the other one says how the code is written, tested and checked.

## The app

- **What it does:** Not decided yet. Ask before assuming.
- **Who it's for:** Not decided yet. Ask before assuming.
- **Bundle ID:** comm.product.Genics
- **Devices:** iPhone, iPhone Duo, iPad, iOS 17.0 or later
- **Languages:** en, ar (main: en)

## Folders

| Folder | What it holds |
|---|---|
| `Config` | Build settings: `Shared`, `Debug` and `Release` |
| `Genics/App` | Entry point and both delegates, in `App/App Delegate` |
| `Genics/DI` | Wiring for the app, each window and each module |
| `Genics/Navigation` | One coordinator per window, which reopens it where it was |
| `Packages/Domain` | What the app is about: entities, use cases and protocols |
| `Packages/DataLayer` | Loads and saves, as the protocols in Domain ask |
| `Packages/Presentation` | Screens, view models, routes and coordinators, one folder for each part of the app |
| `Genics/Modules/Home` | Turns the routes of Home into screens |
| `Packages/Presentation/Sources/Presentation/Settings` | Language, appearance and version |
| `Packages/DesignSystem` | Swift package with colours, fonts, text and shared components |
| `Packages/CoordinatorKit` | Swift package with the coordinator pattern: open a screen, go back, go to the start |
| `Packages/NetworkKit` | Swift package for everything that uses the network |
| `Scripts/check.py` | Builds the app, runs its tests and scores the code against ten rules. `STANDARDS.md` lists them |
| `Packages/AppResources` | String catalog, languages, asset catalog, symbols, accessibility IDs and app constants |
| `Genics/Modules/Onboarding` | The pages people see the first time |
| `Genics/Resources` | Icon, launch screen, privacy manifest |

Files added to the app's folders appear in Xcode by themselves. Don't edit `project.pbxproj` to add a file.

## Rules

- Swift 6 with strict concurrency. The app target runs on the main actor by default; mark data and domain types `nonisolated`.
- Architecture: MVVM + Clean, with each layer in a local package of its own. SwiftUI views hold no logic. An `@Observable` view model does the work and gets what it needs through its initialiser.
- `Packages/Domain` knows no other layer, and never imports SwiftUI, UIKit or a networking library. `Packages/DataLayer` implements its protocols. `Packages/Presentation` uses only `Domain`, never `DataLayer`.
- Only the app target knows all three. It creates the repositories in `DI`, hands them to use cases and view models, and turns routes into screens.
- Make something `public` only when another package or the app uses it. A public struct needs a public initialiser.
- Every text people see comes from `L10n` in `Packages/AppResources`, translated into every language of the app. Never write one in a view.
- Colours, symbols and accessibility identifiers also come from `Packages/AppResources`.
- Arabic is read from right to left. Use leading and trailing, never left and right.
- Screens are built from `DesignSystem` components (`AppText`, `AppButton`, `AppCollection`, `appNavigationBar`). Add a missing component there first.
- Navigation goes through coordinators and `Codable` routes from `CoordinatorKit`. Views never open other screens themselves.
- Requests go through `NetworkKit`: a `Route` case for each endpoint and a `RequestUseCase` with typed input and output. Never use `URLSession` in a view or view model.
- The server address comes from `API_HOST` in `Config`, through `ServerAddress.url()`.
- Build settings live in `Config`, not in the Xcode project.
- Never put passwords, private keys or user tokens in code or `Config`. Keep user tokens in the Keychain.
- No force unwraps and no `print()`. Use `os.Logger`, without private data.
- Ask before adding a dependency, changing the architecture, or raising the minimum iOS version.

## Add a screen

Add a route case, a `show…` function in the coordinator, and the view with its view model in `Packages/Presentation/Sources/Presentation/Home`. Then add a line to `HomeFlowView` in `Genics/Modules/Home`. New data starts in `Domain`, with its repository in `DataLayer`.

## Check your work

```bash
# Build
xcodebuild build -project Genics.xcodeproj -scheme "Genics Debug" -destination 'generic/platform=iOS Simulator'

# Test. Pick an id from the first command.
xcrun simctl list devices available
xcodebuild test -project Genics.xcodeproj -scheme "Genics Debug" -destination 'platform=iOS Simulator,id=<id>'

# Test the network package without a simulator
swift test --package-path Packages/NetworkKit

# Code style
swiftlint lint --strict

# All of it at once: builds, tests, and the ten rules of STANDARDS.md. Add --quick to leave out the build
python3 Scripts/check.py
```

Add tests for new logic, including what happens when it fails. Say what you did not test.

## Stack Smith

The project was created by Stack Smith, which can add parts later. Don't edit or delete `wizard.json`. If a `Wizard updates` folder exists, it holds new versions of files that were changed by hand: merge them, then delete the folder.

## Not decided or done yet

- Set `DEVELOPMENT_TEAM` in `Config/Shared.xcconfig` before running on a real device.
- The colours in `Packages/AppResources` are a starting point. Replace them with your brand, and change `LaunchBackground` in the app to match.
- Have a native speaker check the translations. Xcode marks them "Needs Review".
- The app icon is a temporary letter. Replace the images in `AppIcon.appiconset`, and `LaunchLogo.png`.
