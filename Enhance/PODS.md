# The way out of CocoaPods

Counted from `Podfile`. Add a row for each pod that is missing here, such as one that Ruby code in the `Podfile` adds. A row never disappears.

The state is `open`, then `done` once the app builds and works without the pod. `kept` is only for a pod that I agreed to keep.

| ID | Pod | Version | What it is | Suggested way | What was done | State |
|---|---|---|---|---|---|---|
| P1 | SkeletonView | 1.30.4 | Loading skeleton view (IBDesignable `isSkeletonable` in storyboards/XIBs) | https://github.com/Juanpe/SkeletonView, product SkeletonView. | Migrated to Swift Package `https://github.com/Juanpe/SkeletonView` exact `1.30.4` (product `SkeletonView`), removed from Podfile. | done |
| P2 | Alamofire | 5.11.2 | HTTP networking & reachability | https://github.com/Alamofire/Alamofire, product Alamofire. A later step replaces it, so only move it here. | Migrated to Swift Package `https://github.com/Alamofire/Alamofire` exact `5.11.2` (product `Alamofire`), removed from Podfile. | done |
| P3 | Kingfisher | 5.15.8 | Remote image downloading & caching | https://github.com/onevcat/Kingfisher, product Kingfisher. A later step replaces it, so only move it here. | Migrated to Swift Package `https://github.com/onevcat/Kingfisher` exact `5.15.8` (product `Kingfisher`), removed from Podfile. | done |
| P4 | IQKeyboardManagerSwift | 8.0.1 | Automatic keyboard avoidance & dismiss on tap | https://github.com/hackiftekhar/IQKeyboardManager, product IQKeyboardManagerSwift. A later step replaces it, so only move it here. | Migrated to Swift Package `https://github.com/hackiftekhar/IQKeyboardManager` exact `8.0.1` (product `IQKeyboardManagerSwift`), removed from Podfile. | done |
| P5 | lottie-ios | 4.6.0 | Vector animation player (`loadingspinner.json` in `SplashViewController`) | https://github.com/airbnb/lottie-spm, product Lottie. | Migrated to Swift Package `https://github.com/airbnb/lottie-spm` exact `4.6.0` (product `Lottie`), removed from Podfile. | done |
| P6 | SwiftyJSON | 4.3.0 | JSON parsing (`ProfileViewModel`, `SVC Header`) | https://github.com/SwiftyJSON/SwiftyJSON, product SwiftyJSON. A later step replaces it, so only move it here. | Migrated to Swift Package `https://github.com/SwiftyJSON/SwiftyJSON` exact `4.3.0` (product `SwiftyJSON`), removed from Podfile. | done |
| P7 | JGProgressHUD | 2.2 | Loading HUD overlay (`CommonViews` and ViewModels) | https://github.com/JonasGessner/JGProgressHUD, product JGProgressHUD. A later step replaces it, so only move it here. | Migrated to Swift Package `https://github.com/JonasGessner/JGProgressHUD` at tag `v2.2` revision `78d7cd35f1d90ff74fd82e486f2cbe4b24be8cf9` (product `JGProgressHUD`), removed from Podfile. | done |
| P8 | SnapKit | 5.0.1 | Auto Layout DSL (0 active Swift imports) | https://github.com/SnapKit/SnapKit, product SnapKit. | Migrated to Swift Package `https://github.com/SnapKit/SnapKit` exact `5.0.1` (product `SnapKit`), removed from Podfile. | done |
| P9 | RxSwift | not locked | look in `Pods` | https://github.com/ReactiveX/RxSwift, product RxSwift. A later step replaces it, so only move it here. |  | open |
| P10 | RxCocoa | not locked | look in `Pods` | https://github.com/ReactiveX/RxSwift, product RxCocoa. A later step replaces it, so only move it here. |  | open |
