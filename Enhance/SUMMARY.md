# Summary for the owner

## Step 11: Share one design

- Added `Packages/DesignSystem` with named colour, font and spacing tokens plus shared `AppConditionLabel` and `AppSectionHeader` components, and unit tests in `Packages/DesignSystem/Tests` and `GithubgenicsTests/DesignSystemTests.swift`.
- Added `Githubgenics/Assets/Colors.xcassets` with light and dark values named after their job; merged equal colours and replaced inline storyboard/XIB colours with the named tokens. Appearance is unchanged.
- Organized the 19 catalog pictures into feature folders (`Authentication`, `Home`, `Profile`, `Repositories`, `Common`) with consistent names, and moved the two loose files `images/1.png` and `images/2.png` into `Common` as `promoOne` and `promoTwo`.
- Replaced 11 duplicate condition-label frames and the two duplicate section-header builders with the shared components.
- Verified with `swiftlint lint --strict --quiet` and `bash Enhance/build.sh` (all package tests and simulator app tests pass).

### Pictures and colours nobody uses

I have **not deleted** any of these. Please tell me whether you want them deleted.

Pictures nobody uses (all still in `Githubgenics/Assets/Assets.xcassets/Common` or `Repositories`, under their new names):

| New name | Old name or place | Where it came from |
| --- | --- | --- |
| `favoriteStarAlternate` | `fav_star-Red` | Original catalog |
| `follow` | `follow` | Original catalog |
| `like` | `like` | Original catalog |
| `organizationAlternate` | `org` | Original catalog |
| `placeholder` | `placeholder` (`placeholder.svg`) | Original catalog |
| `unlike` | `unlike` | Original catalog |
| `promoOne` | `images/1.png` | Loose file outside any catalog |
| `promoTwo` | `images/2.png` | Loose file outside any catalog |

Colours nobody uses:

| Current token | Old catalog names | Note |
| --- | --- | --- |
| `buttonBackground` | `Button` | White in light mode, blue in dark mode; kept in `Colors.xcassets` as an unused token |
| `sectionMuted` | `Section`, `Section Background Color` | Equal grey; merged into one unused token |
| (removed from catalog, never referenced) | `Tool Bar Button` | White in both modes; was never used in a storyboard, XIB or Swift file |

### Still to decide later

- Rotate the old GitHub OAuth `client_secret` because it remains in Git history, and supply the new one through a git-ignored `Secrets.plist` or a token-exchange backend.
