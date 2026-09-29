<div align="center">

# 🎬 Movies App Showcase

### A next-gen **Spatial Cinema & Streaming** experience for iOS

*Holographic cards • 360° spatial player • Home Screen widgets • Clean Architecture*

![Platform](https://img.shields.io/badge/Platform-iOS%2017.0%2B-blue?logo=ios&logoColor=white)
![Language](https://img.shields.io/badge/Swift-6.0-F05138?logo=swift&logoColor=white)
![UI](https://img.shields.io/badge/UI-SwiftUI-007AFF?logo=swift&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20SOLID-brightgreen)
![Widgets](https://img.shields.io/badge/Widgets-WidgetKit-FF6B35)
![License](https://img.shields.io/badge/License-MIT-blue)
![Build](https://img.shields.io/badge/build-passing-brightgreen)

</div>

---

## ✨ Highlights

| | |
|:---|:---|
| 🪐 **Immersive Discovery** | Holographic rank cards (`HolographicRankCard`), spatial audio lounge cards (`SpatialAudioCard`) & animated equalizer wave bars (`EqualizerWaveBar`) |
| 📺 **Home Screen Widgets** | Small (`systemSmall`), medium (`systemMedium`) & large (`systemLarge`) WidgetKit widgets bundled in `MoviesWidgets` |
| 🔗 **Deep Linking** | Custom URL scheme routing via `moviesapp://` (e.g., `moviesapp://movie_details/solaris_echo`, `moviesapp://player/solaris_echo?episode=1`) |
| ▶️ **Native Playback** | AVFoundation player with playback rate selection (0.5x–2.0x), head-tracking toggle & X-ray cast controls, streaming a public CC-BY sample clip |
| 📡 **Google Cast** | Cast integration via Google Cast SDK 4.8.3 |
| 🌍 **Localization** | Multi-language support (🇬🇧 🇸🇦 🇬🇷 🇪🇸 🇫🇷 🇩🇪 🇯🇵) via String Catalogs (`Localizable.xcstrings`) with dynamic layout adaptation |
| 🌗 **Theming** | Cinematic Dark (Obsidian) / Spatial Light (Quartz) / System with persistent settings in SwiftData and quick language & theme dialog |
| ✨ **Fluid Motion** | Spring physics, matched geometry effects & a liquid bottom dock (`LiquidBottomDock`) for seamless navigation |
| 🤖 **App Intents** | Exposes core app actions (`PlayMovieIntent`, `ToggleWatchlistIntent`) to Siri, Shortcuts, and system intelligence |

## 📸 Screenshots

| Theme | Home | Player | Details |
|:---|:---:|:---:|:---:|
| 🌗 **Cinematic Dark — Obsidian** | 🔜 | 🔜 | 🔜 |
| 🌕 **Spatial Light — Quartz** | 🔜 | 🔜 | 🔜 |

> 💡 *Screenshots coming soon — captures will be added here once finalized.*

## 🏗 Architecture

Strict Clean Architecture with SOLID principles, Swift Concurrency (`async/await`, actors) and a `Resource` wrapper for predictable error handling:

```mermaid
flowchart LR
    UI["🖥 Presentation<br/>SwiftUI Screens · Components<br/>ViewModels (@Observable)"]
    DOM["💎 Domain<br/>Models · UseCases<br/>Repository protocols"]
    DAT["🗄 Data<br/>SwiftData AppStore · Repositories<br/>Static Data Source"]

    UI -->|"calls"| DOM
    DOM -->|"implemented by"| DAT
    DAT -->|"Resource results"| DOM
    DOM -->|"state"| UI
```

```
moviesapp-ios/
├── MoviesApp/
│   ├── 🚀 App/                 # MoviesApp.swift, ContentView.swift
│   ├── 🗄 Data/
│   │   ├── Local/              # SwiftData persistent store (AppStore.swift)
│   │   ├── Repositories/       # Repository implementations (RepositoryImpls.swift)
│   │   └── Static/             # MovieStaticDataSource.swift (offline catalog, mock users)
│   ├── 💎 Domain/
│   │   ├── agent/              # App Intents (MoviesIntents.swift)
│   │   ├── Models/             # Pure Swift domain models (Movie, Episode, AppSettings, Resource)
│   │   ├── Repositories/       # Repository protocols (Repositories.swift)
│   │   └── UseCases/           # Single-responsibility use cases (UseCases.swift)
│   ├── 🖥 Presentation/
│   │   ├── Components/         # MovieCard, EqualizerWaveBar, LiquidBottomDock, HolographicRankCard, SpatialAudioCard, LanguageThemeDialog
│   │   ├── DI/                 # DIContainer.swift (live, preview, mock dependency injection)
│   │   ├── Navigation/         # Route.swift (enum Route, deep linking parser)
│   │   ├── Screens/            # HomeScreen, ExploreScreen, MovieDetailsScreen, PlayerScreen, SpatialLoungeScreen, MySpaceScreen
│   │   └── ViewModels/         # @Observable view models (Home, Explore, Details, Player, MySpace, AppTheme)
│   ├── 🎨 Theme/               # Brand colors, typography, spatial theme environments
│   └── 📦 Resources/           # Info.plist, Localizable.xcstrings (7 languages), Secrets.example.xcconfig, ImageAssets
├── 📺 MoviesWidgets/           # WidgetKit target
│   ├── MoviesWidgetsBundle.swift
│   ├── MoviesSmallWidget.swift
│   ├── MoviesMediumWidget.swift
│   ├── MoviesLargeWidget.swift
│   └── MoviesWidgetShared.swift
├── 🧪 MoviesAppTests/          # Unit, Domain, Repository, ViewModel & Route test suite
├── 🎭 MoviesAppUITests/        # UI & smoke testing suite
└── 📦 MoviesApp.xcodeproj/     # Xcode project definition
```

## 🧰 Tech Stack

| Layer | Tools |
|:---|:---|
| **UI** | SwiftUI, Observation (`@Observable`), WidgetKit |
| **Concurrency** | Swift 6 strict concurrency, actors, structured tasks |
| **Persistence** | SwiftData (`AppStore.swift`) |
| **Media Playback** | AVFoundation (`AVPlayer`, speed & head-tracking controls) |
| **Casting** | Google Cast SDK 4.8.3 |
| **Images** | Kingfisher 7.12.0 (with bundled offline-first `ImageAssets` resolver) |
| **System / AI** | App Intents (`MoviesIntents.swift`) |
| **Localization** | String Catalogs (`Localizable.xcstrings` supporting 7 languages) |
| **Testing** | XCTest — unit, ViewModel, SwiftData & UI test targets |

## 🚀 Getting Started

### Prerequisites

- **Xcode 16.0+** (project uses `objectVersion = 77`, iOS 17.0 SDK)
- An iPhone simulator or physical device running iOS 17.0+

### Setup

```bash
git clone https://github.com/mohamedelandy/moviesapp-ios.git
cd moviesapp-ios
open MoviesApp.xcodeproj
```

1. **Resolve packages** if prompted: `File > Packages > Resolve Package Versions` (Kingfisher 7.12.0 & Google Cast SDK 4.8.3 are pinned via `Package.resolved`).
2. **Run**: Select your target device/simulator and press `Cmd+R`.

> 🔐 **No secrets setup required to build.** The app target's base configuration is the
> committed `MoviesApp/Resources/Secrets.example.xcconfig`, which contains no real values.
> To supply your own keys, create a gitignored `Secrets.xcconfig` next to it; the template
> `#include?`s it last, so anything you set there overrides the blank default:
> ```bash
> cp MoviesApp/Resources/Secrets.example.xcconfig MoviesApp/Resources/Secrets.xcconfig
> ```

## 🧪 Testing

Run unit and UI tests natively through Xcode (`Cmd+U`), or via command line:

```bash
xcodebuild test -scheme MoviesApp -destination 'platform=iOS Simulator,name=iPhone 17'
```

A standalone `Package.swift` is also included for zero-dependency command-line validation.

## 📄 License

Distributed under the MIT License. See [`LICENSE`](LICENSE) for more information.

## ⚠️ Disclaimer

This is an independent, educational showcase project. It is **not affiliated with,
endorsed by, or sponsored by Netflix, Inc.** or any other streaming provider. All
titles, characters, and loglines in the bundled sample data are fictional and
written for this project. The player streams a public CC-BY sample clip
("Big Buck Bunny", Blender Foundation) as a stand-in for a licensed stream. "Netflix" and "My List" are trademarks of their
respective owners and are used here only descriptively.

---

<div align="center">

*Built as a showcase for modern native SwiftUI development.* 🚀

</div>
