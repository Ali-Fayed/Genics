# Genics: engineering standards

These rules apply to every change, by people and by AI agents. They took the place of the rules this app had before. When anything else disagrees, this file wins. Ask before you leave a rule out.

## When a task is finished

- `sh Enhance/finish-step.sh` accepted it: the app builds, its tests pass, and no rule is broken in more places than before. Every step brings the app closer to 10 of 10.
- The code and its tests are written in the same task. A type with logic and no test is not finished.
- The build and every test ran, and SwiftLint has no warnings. Say what you ran. Never say that something works when you didn't check it.
- Every new screen was looked at in light and dark, with large text, and in every language, Arabic from right to left.
- Every text exists in every language of the app.
- No permission, entitlement or background mode was added that the code doesn't use.
- Nothing was written twice. The second time a view or some logic is needed, it moves to one shared place.

## How to work

- Build one feature at a time: its code, its tests, its texts, then check it.
- Ask before you add a dependency, change the architecture or the oldest supported system, or rewrite tests that exist.
- List older problems that you find. Don't fix them in the middle of another task.
- Every folder in the app target is a real file-system-synchronized Xcode folder (`PBXFileSystemSynchronizedRootGroup`), never a manual yellow `PBXGroup` — the folder structure on disk and in Xcode always stay identical.
- Zero `.storyboard` or `.xib` files are allowed — all screens and launch UI use SwiftUI (and `UILaunchScreen` in `Info.plist`). Convert every refactorable UIKit/AppKit class to SwiftUI; as a special case, important UIKit code inside `.swift` that relies on system APIs without a SwiftUI equivalent may remain inside a focused `UIViewRepresentable` or `UIViewControllerRepresentable` wrapper with a short comment explaining why.
- No class, view or other type is longer than 250 lines, and no file either. Strictly one top-level type (`struct`, `class`, `enum`, `actor`, or `protocol`) per Swift file — never put two views, DTOs, models, classes, structs, enums or protocols in the same file (for example `AccessTokenDTO.swift` and `UserDTO.swift`, never `GitHubDTOs.swift`; nested helpers such as `CodingKeys` stay inside their parent). Give a view smaller views in their own files, and put the rest into extensions by topic, each in a file such as `HomeView+Toolbar.swift`. Every type and function that others use has a `///` comment that says what it is for.

## The ten rules

The person decides how this app is built, and the AI works inside these rules. `Enhance/check.py` checks them, and a rule only counts when nothing breaks it.

1. Build Integrity — The app builds successfully across supported platforms and configurations.
2. Test Reliability — Automated tests verify functionality and prevent regressions.
3. Architecture Compliance — Code follows the selected architecture, separation of concerns and dependency boundaries.
4. Code Quality — Code remains modular, readable, reusable and maintainable.
5. Performance Efficiency — CPU usage, rendering, launch time and expensive operations are optimized.
6. Memory Management — Memory leaks, retain cycles and unnecessary allocations are addressed.
7. Concurrency & Thread Safety — Background operations, shared state and main-thread execution are handled safely.
8. Security & Privacy — Credentials, network communication and sensitive data are protected.
9. Asset & Resource Management — Images, icons, colors, fonts and other resources are centralized and optimized.
10. Production Readiness — Error handling, localization, accessibility and release configuration meet production standards.

- Repair the cause. Never change the check, its list of folders or its limits to reach the score.
- The check compares words, so it can be wrong about a line. Only then, end that line with `// rule-exception: <why it is right>`. Every exception is shown with the score, so tell the person about a new one.

## The top of a file

Every Swift file, also tests and packages, begins with this comment. The date is the day the file was made.

```swift
//
//  FileName.swift
//  Genics
//
//  Created by Ali Fayed on DD/MM/YYYY.
//  Copyright © YYYY Genics. All rights reserved.
//
```

## Structure

- Views show state and pass on what people do. The logic lives in view models, which call use cases.
- `Domain` is plain Swift without Apple's interface frameworks. `DataLayer` turns answers from servers into the app's own types, and those server types never leave it. Organise each layer by feature/module folder, with every DTO, entity, repository, use case, view model and view in its own single-type file (for example `UserDTO.swift`, never `GitHubDTOs.swift`).
- Pass what a type needs through its initializer. No dependency injection framework, and no `.shared` in business logic.
- Put a protocol where one part of the app meets another, and keep it small. Share behaviour through protocols and composition. Classes are `final`.
- Screens are made of `DesignSystem` components. Read a mockup as a list of components: use the ones there are, add the missing ones there, then put the screen together. Never duplicate inline-styled SwiftUI UI elements (`Text` styles, `TextField`, `SecureField`, `Button`, cards, list rows, badges, headers, avatars, loading/empty/error states) across screens — extract any repeated SwiftUI element into a reusable component inside `DesignSystem` (one component per file) and reuse it everywhere.
- Colours, fonts and spacing come from their named tokens. No hex values and no fixed colours in a screen.
- Colours have an asset catalog of their own, `Colors.xcassets`, are named after their job, and each has a light and a dark version. Pictures are in `Assets.xcassets`, in a folder for each part of the app. No picture lies outside a catalog, and nothing stays that nobody uses.
- Only coordinators open screens, sheets and alerts. Each flow has one `Codable` route enum and one place that turns routes into screens.
- Moving between screens never loads data again. Loading follows `task(id:)`.

## Layout and devices

- Lay out from size classes, the space of the container and the safe area. Never from `UIScreen.main`, the kind of device, its orientation or fixed widths.
- The app is resized while it runs: turning, split view, iPad windows and folding. None of these lose what someone typed, and none load data again.
- The safe area can differ on each side. Never assume that leading and trailing are equal.
- Use the system's navigation, tabs, toolbars and sheets, and style them. Don't rebuild them. Every tab has a title and a symbol.
- Several windows can be open. What belongs to one window stays in that window, and never in `UserDefaults`.
- Anything only iPhone Duo has, such as its fold and camera regions, is behind `#available(iOS 27.1, *)`. Keep what people tap away from both. The hinge never decides the layout.
- Check iPhone, iPad and, with Xcode 27.1 or later, iPhone Duo closed, open and in split view.

## Swift

- Swift 6 with strict concurrency. Use `async` and `await`, not completion handlers or `DispatchQueue.main.async`.
- Work that belongs to a screen runs in `.task`, so it ends with the screen. Keep a `Task` only for work that has to outlive it, and cancel it on purpose.
- Use an `actor` for state that several tasks change. No `@unchecked Sendable` without a comment that says why it is safe.
- Use `@Observable`, not `ObservableObject`. Don't give a `@State` property a value both where it is declared and in `init`.
- Prefer `struct`, `guard` and the narrowest access. No force unwraps, no `try!`, no `print()`, no `AnyView`.
- Money is a `Decimal`, and travels as text. Never a `Double`.
- The app supports iOS 17.0. Put newer features behind `#available`, in one place, with something in the `else` that does the same job on older systems.
- Don't use anything Apple has deprecated when there is a replacement. Previews use `#Preview`.
- Zero yellow compiler or Xcode warnings — fix every deprecation, Swift 6 concurrency/`Sendable` warning, unused value, asset warning, and recommended project setting cleanly rather than suppressing them.

## Memory, speed and threads

- Nothing slow runs on the main actor: reading files, decoding large answers, working on pictures, or a database query over many rows.
- Know who owns each closure, delegate, timer, observer and `Task`. Delegates are `weak`, a stored closure captures `[weak self]`, and everything that was started is stopped.
- Two tasks never change the same value without an actor or a lock. Never block a thread to wait for `async` work, with a semaphore or `DispatchQueue.main.sync`.
- A `body` only describes the view. No sorting, formatting or loading in it. Long lists are lazy and have steady ids, and pictures are decoded at the size they are shown.
- Measure with Instruments before and after you make something faster.

## Errors

- Each feature has its own error type. People see a clear sentence in their language and a way to go on.
- Log the original error with `os.Logger` before turning it into another one. No empty `catch`.
- Nothing may crash on purpose or by accident: check an index, a divisor, a date and every value from outside before using it.
- Every screen that loads shows progress, something for an empty list, and another try after a failure.

## Tests

- Unit tests use Swift Testing (`@Test`, `#expect`). XCTest is only for UI tests and measuring speed.
- Test every type with logic: each change of state, each branch and each failure. A test of only the good case is not enough.
- One behaviour in each test, with a name that reads as a sentence. Use small stand-ins written by hand.
- Repair a test that sometimes fails. Don't just run it again.

## Languages and accessibility

- Use iOS 17+ String Catalogs (`Localizable.xcstrings`, plus `InfoPlist.xcstrings` for permission reasons) with `LocalizedStringResource` and typed keys (`L10n`). Never add legacy `.strings` or `.stringsdict` files.
- No text for people is written in code, also not in an alert, an error, `String(…)` or an accessibility label. It has a typed key, so a typo doesn't compile. Pictures and symbols have typed names too.
- Use leading and trailing, and check that arrows and pictures point the right way in Arabic. A person reviews Arabic texts about money or health.
- Format dates, numbers and prices for the person's region.
- Buttons have labels that VoiceOver can read. Text grows with the system's setting, and never gets cut off.
- Text on glass or a picture stays readable in light and dark.

## Security and privacy

- Tokens and passwords are kept in the Keychain. Never in `UserDefaults`, `Info.plist`, `Config` or Git.
- Logs never hold tokens, passwords, email addresses or anything else about a person.
- Connections use HTTPS. Don't turn App Transport Security off, and don't set an upper limit for the TLS version.
- A Keychain item is readable only while this device is unlocked, and isn't copied to another one (`kSecAttrAccessibleWhenUnlockedThisDeviceOnly`). Valuable ones also need Face ID or Touch ID through `SecAccessControl`, never an answer that the app stores.
- Use CryptoKit. No MD5, SHA-1, DES or ECB, no key in the code, and random values only from the system.
- A web view opens only known addresses, gets no more script access than it needs, and never shows a sign-in page. Signing in goes through `ASWebAuthenticationSession`.
- Hide private screens in the app switcher, and don't leave private text on the shared clipboard.
- Only public keys may be in the app. The server checks every permission again, because an app can be changed. Ask it for App Attest before payments or account changes.
- When a check fails or can't be made, the answer is no.
- Check everything that comes from a server, a link, a file or an AI model before you use it.
- Only try a request again when that can't do something twice. A payment or a change carries a key that makes it count once.
- Read the kind of biometrics from the system. Never write "Face ID" in a text without checking.
- Keep `PrivacyInfo.xcprivacy` right when you add a library or use another API.

## Artificial intelligence in the app

- Keep the model behind a protocol, check at runtime that it is there, and offer something that works without it.
- Work on the device first. Ask for permission before anything personal goes to another company's model.
- A model never sends, pays or deletes by itself. The person confirms, and that check is code, not a sentence in the prompt.
