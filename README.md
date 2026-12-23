# Demo Bank

A simplified retail banking app for iOS: launch screen, mock login, account summary and tab navigation.

## Build and run

1. Open `DemoBank.xcodeproj` in Xcode 16 or later.
2. Select the `DemoBank` scheme and an iPhone simulator (iOS 17 or later).
3. Press `Cmd + R` to run, or `Cmd + U` to run the unit tests.

Login with `testuser` / `Password123`.

## Architecture

Clean Architecture with MVVM.

| Folder | Contents |
|---|---|
| `App` | App entry point, root navigation, dependency setup |
| `Domain` | Entities, repository protocols, use cases |
| `Data` | API call and mock repositories |
| `Presentation` | SwiftUI views and view models |

Views talk to view models, view models call use cases, and use cases depend on repository protocols. The `Data` layer implements those protocols, so `Domain` knows nothing about networking or UI.

## Libraries

Only Apple frameworks: SwiftUI, Observation, Foundation (`URLSession`) and XCTest. There are no third-party dependencies.

## Key decisions

- **SwiftUI and `@Observable`** keep the UI and state code small.
- **`URLSession` with async/await** is enough for a single GET request.
- **Initializer injection** through `AppContainer` lets tests use fakes without a DI library.
- **One `CustomerViewModel`** is shared by Home and Profile, so switching tabs does not repeat the network call.
- **Single app target** with layers as folders, which is sufficient at this size.

## Optional features included

Account details, logout, pull to refresh, retry on failure, system dark mode and basic accessibility.

## Limitations

- Login is mocked and the session is not saved between launches.
- Account data is hard-coded.
- No offline caching.
- Payments and Cards are placeholders.
- No UI tests.
