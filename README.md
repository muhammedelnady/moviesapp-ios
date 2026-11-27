<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/banner-dark.svg" />
  <source media="(prefers-color-scheme: light)" srcset="./assets/banner-light.svg" />
  <img width="100%" src="./assets/banner-dark.svg" alt="MoviesApp iOS — Spatial Cinema &amp; Streaming Showcase" />
</picture>

<p align="center">
  <b>Native iOS Spatial Cinema &amp; Streaming Showcase built with Swift 6 strict concurrency, SwiftUI, Clean Architecture, SwiftData persistence, WidgetKit extensions, Google Cast, and Siri App Intents.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/PLATFORM-iOS_17.0%2B-007AFF?style=for-the-badge&logo=apple&logoColor=white&labelColor=0D1117" alt="Platform iOS 17+" />&nbsp;
  <img src="https://img.shields.io/badge/SWIFT-6.0_CONCURRENCY-F05138?style=for-the-badge&logo=swift&logoColor=white&labelColor=0D1117" alt="Swift 6.0" />&nbsp;
  <img src="https://img.shields.io/badge/UI-SWIFTUI_%2B_WIDGETKIT-818CF8?style=for-the-badge&logo=swift&logoColor=white&labelColor=0D1117" alt="SwiftUI & WidgetKit" />&nbsp;
  <img src="https://img.shields.io/badge/ARCHITECTURE-CLEAN_%2B_SOLID-10B981?style=for-the-badge&labelColor=0D1117" alt="Clean Architecture" />&nbsp;
  <a href="LICENSE"><img src="https://img.shields.io/badge/LICENSE-MIT-F59E0B?style=for-the-badge&labelColor=0D1117" alt="MIT License" /></a>
</p>

<p align="center">
  <sub>Sister Android Showcase: <a href="https://github.com/muhammedelnady/moviesapp-android"><b>moviesapp-android</b> (Kotlin 2.2 · Jetpack Compose · Media3 Cast · AppFunctions AI)</a></sub>
</p>

</div>

---

## 1. Visual Showcase — Cinematic Dark & Spatial Light

### Cinematic Dark — Obsidian Theme

<table width="100%">
  <thead>
    <tr>
      <th width="33%" align="center">Immersive Home &amp; Liquid Dock</th>
      <th width="33%" align="center">Movie Details &amp; Episodes</th>
      <th width="33%" align="center">360° Atmos Spatial Player</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center"><img src="assets/screenshots/home-dark.png" alt="iOS Home Dark Obsidian Theme" width="100%" /></td>
      <td align="center"><img src="assets/screenshots/details-dark.png" alt="iOS Movie Details Dark Obsidian Theme" width="100%" /></td>
      <td align="center"><img src="assets/screenshots/player-dark.png" alt="iOS Spatial Player Dark Obsidian Theme" width="100%" /></td>
    </tr>
  </tbody>
</table>

### Spatial Light — Quartz Theme

<table width="100%">
  <thead>
    <tr>
      <th width="33%" align="center">Spatial Light Home</th>
      <th width="33%" align="center">Spatial Light Details</th>
      <th width="33%" align="center">Spatial Light Player</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center"><img src="assets/screenshots/home-light.png" alt="iOS Home Spatial Light Theme" width="100%" /></td>
      <td align="center"><img src="assets/screenshots/details-light.png" alt="iOS Movie Details Spatial Light Theme" width="100%" /></td>
      <td align="center"><img src="assets/screenshots/player-light.png" alt="iOS Spatial Player Spatial Light Theme" width="100%" /></td>
    </tr>
  </tbody>
</table>

---

## 2. Reviewer's Guide (5-Minute Tour)

| Engineering Concern | Key Implementation Files | Verification / Test Targets |
| :--- | :--- | :--- |
| **Clean Architecture & DI Root** | `MoviesApp/Domain/Models/Movie.swift`, `MoviesApp/Domain/UseCases/UseCases.swift`, `MoviesApp/Presentation/DI/DIContainer.swift` | `MoviesAppTests/` (Domain, UseCase & Repository specs) |
| **Swift 6 Concurrency & SwiftData** | `MoviesApp/Data/Local/AppStore.swift`, `MoviesApp/Data/Repositories/RepositoryImpls.swift` | `MoviesAppTests/` (In-memory `ModelContainer` persistence tests) |
| **Spatial Cinema UI & Liquid Motion** | `MoviesApp/Presentation/Screens/HomeScreen.swift`, `HolographicRankCard.swift`, `SpatialAudioCard.swift`, `LiquidBottomDock.swift` | `MoviesAppUITests/HomeScreenUITests.swift` |
| **360° AVPlayer, X-Ray & Google Cast** | `MoviesApp/Presentation/Screens/PlayerScreen.swift`, `MoviesApp/Presentation/ViewModels/PlayerViewModel.swift` | `MoviesAppTests/` (Playback state, speed & X-Ray controls) |
| **Home Screen WidgetKit Suite** | `MoviesWidgets/MoviesSmallWidget.swift`, `MoviesMediumWidget.swift`, `MoviesLargeWidget.swift`, `MoviesWidgetShared.swift` | `WidgetsPreviewModal.swift` + WidgetKit Extension target |
| **Siri & System Intelligence** | `MoviesApp/Domain/agent/MoviesIntents.swift` (`PlayMovieIntent`, `ToggleWatchlistIntent`) | App Intents metadata compilation & deep-link routing tests |
| **7-Locale String Catalogs & RTL** | `MoviesApp/Resources/Localizable.xcstrings`, `MoviesApp/Presentation/Components/LanguageThemeDialog.swift` | Runtime EN / AR (RTL) / EL / ES / FR / DE / JA switching |

---

## 3. Feature Highlights

- **Immersive Spatial Discovery:** Holographic top-rank cards (`HolographicRankCard`), 360° spatial audio lounge (`SpatialAudioCard`), animated equalizer wave bars (`EqualizerWaveBar`), and spring-driven `LiquidBottomDock` navigation.
- **Multi-Size WidgetKit Extensions:** Small (`systemSmall`), medium (`systemMedium`), and large (`systemLarge`) iOS Home Screen widgets bundled inside `MoviesWidgets`.
- **Deep-Link Navigation Engine:** Deterministic URL routing via `moviesapp://` (`moviesapp://home`, `moviesapp://movie_details/solaris_echo`, `moviesapp://player/solaris_echo?episode=1`).
- **Native AVFoundation Playback & Google Cast:** Variable speed (`0.5x–2.0x`), head-tracking indicator, X-Ray cast overlays, and Google Cast SDK `4.8.3` session handoff.
- **Zero-Restart Theme & 7-Language Localization:** Live switching between *Cinematic Dark (Obsidian)*, *Spatial Light (Quartz)*, and *System* alongside 7 languages (including full Arabic RTL layout mirroring) persisted in SwiftData.
- **App Intents Integration:** Exposes `PlayMovieIntent` and `ToggleWatchlistIntent` directly to Siri, Apple Shortcuts, and Spotlight.

---

## 4. Clean Architecture & Data Flow

Strict unidirectional Clean Architecture using Swift 6 `Sendable` models, `@Observable` view models, and a typed `Resource<T>` state wrapper:

```mermaid
flowchart LR
    UI["Presentation Layer<br/>SwiftUI Screens · Components<br/>@Observable ViewModels"]
    DI["Composition Root<br/>DIContainer (live · preview · mock)"]
    DOM["Domain Layer<br/>Pure Swift 6 Models · UseCases<br/>Repository Protocols · App Intents"]
    DAT["Data Layer<br/>SwiftData AppStore · Repositories<br/>Bundled Offline Catalog"]

    DI --> UI
    DI --> DAT
    UI -->|"invokes"| DOM
    DAT -->|"implements"| DOM
    DAT -->|"Resource<T>"| UI
```

### Annotated Project Structure

```text
moviesapp-ios/
├── MoviesApp/
│   ├── App/                        # MoviesApp.swift entry point & ContentView root router
│   ├── Data/
│   │   ├── Local/                  # SwiftData persistent container (AppStore.swift)
│   │   ├── Repositories/           # Concrete repository implementations (RepositoryImpls.swift)
│   │   └── Static/                 # Bundled offline-first sci-fi catalog (MovieStaticDataSource.swift)
│   ├── Domain/
│   │   ├── agent/                  # Siri & Shortcuts App Intents (MoviesIntents.swift)
│   │   ├── Models/                 # Pure Swift 6 domain entities & Resource<T> wrapper
│   │   ├── Repositories/           # Domain repository protocols
│   │   └── UseCases/               # Single-responsibility domain use cases
│   ├── Presentation/
│   │   ├── Components/             # HolographicRankCard, SpatialAudioCard, LiquidBottomDock, LanguageThemeDialog
│   │   ├── DI/                     # DIContainer.swift (live, preview, mock)
│   │   ├── Navigation/             # Route enum & moviesapp:// deep-link parser
│   │   ├── Screens/                # Home, Explore, MovieDetails, Player, SpatialLounge, MySpace
│   │   └── ViewModels/             # @Observable ViewModels (Home, Explore, Details, Player, MySpace, AppTheme)
│   ├── Theme/                      # Obsidian dark & Quartz light spatial tokens
│   └── Resources/                  # Info.plist, Localizable.xcstrings (7 locales), Secrets.example.xcconfig, ImageAssets
├── MoviesWidgets/                  # Small, Medium & Large WidgetKit Home Screen extensions
├── MoviesAppTests/                 # Unit, Domain, Repository, ViewModel & Route test suite
├── MoviesAppUITests/               # XCUITest end-to-end smoke & navigation tests
└── Package.swift                   # Standalone Swift Package manifest for CLI validation
```

---

## 5. Tech Stack

| Layer | Technology |
| :--- | :--- |
| **UI & Widgets** | SwiftUI, Observation (`@Observable`), WidgetKit (`systemSmall`, `systemMedium`, `systemLarge`) |
| **Language & Concurrency** | Swift 6.0 strict concurrency, `async/await`, `Sendable` domain boundaries |
| **Local Persistence** | SwiftData (`WatchlistEntry`, `PlaybackProgress`, `DownloadEntry`, `AppSetting`) |
| **Media & Casting** | AVFoundation (`AVPlayer`, playback speed, X-Ray HUD) + Google Cast SDK `4.8.3` |
| **Image Pipeline** | Kingfisher `7.12.0` + offline-first `AppImageResolver` bundled asset catalog |
| **System Intelligence** | Apple `AppIntents` (`PlayMovieIntent`, `ToggleWatchlistIntent`) |
| **Localization** | Xcode String Catalogs (`Localizable.xcstrings` — EN, AR RTL, EL, ES, FR, DE, JA) |
| **Quality Assurance** | XCTest & XCUITest (`MoviesAppTests`, `MoviesAppUITests`) |

---

## 6. Getting Started & Verification

### Prerequisites

- **Xcode 16.0+** (iOS 17.0+ SDK)
- iOS Simulator or physical iPhone running iOS 17.0+

### Quick Start

```bash
git clone https://github.com/muhammedelnady/moviesapp-ios.git
cd moviesapp-ios
open MoviesApp.xcodeproj
```

1. **Package Resolution:** Kingfisher `7.12.0` and Google Cast SDK `4.8.3` are pinned via `Package.resolved`. If prompted in Xcode, select `File > Packages > Resolve Package Versions`.
2. **Build & Run:** Select an iPhone Simulator and press `Cmd + R`.

> **Zero Secrets Required:** The project builds and runs out of the box using `MoviesApp/Resources/Secrets.example.xcconfig` (which contains zero real credentials) and an offline-first bundled catalog. Optional local overrides in `Secrets.xcconfig` are strictly gitignored.

### Running Automated Tests

```bash
xcodebuild test \
  -project MoviesApp.xcodeproj \
  -scheme MoviesApp \
  -destination 'platform=iOS Simulator,name=iPhone 17'
```

---

## 7. License & Disclaimer

- **License:** Distributed under the [MIT License](LICENSE).
- **Disclaimer:** Independent architectural showcase project — **not affiliated with, endorsed by, or sponsored by Netflix, Inc.** or any streaming provider. All catalog titles, characters, and synopses are fictional and authored specifically for this showcase; video playback uses the public CC-BY *"Big Buck Bunny"* sample clip (Blender Foundation).
