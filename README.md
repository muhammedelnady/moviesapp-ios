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
| 🪐 **Immersive Discovery** | Holographic rank cards, spatial audio cards & animated equalizer wave bars that adapt dynamically |
| 📺 **Home Screen Widgets** | Small, medium & large WidgetKit widgets that sync seamlessly with the main app |
| 🔗 **Deep Linking** | Custom URL scheme routing (e.g., `moviesapp://movie_details/123`) |
| ▶️ **Native Playback** | AVFoundation player with playback speed, head-tracking & X-ray controls, streaming a public CC-BY sample clip |
| 📡 **Google Cast** | Cast support via the Google Cast SDK |
| 🌍 **Localization** | Multi-language support (🇬🇧 🇸🇦 🇬🇷 🇪🇸 🇫🇷 🇩🇪 🇯🇵) via String Catalogs |
| 🌗 **Theming** | Cinematic Dark / Spatial Light / System with language & theme dialog |
| ✨ **Fluid Motion** | Spring physics, matched geometry effects & a liquid bottom dock for premium transitions |
| 🤖 **App Intents** | Exposes app actions to Siri, Shortcuts and system intelligence |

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
MoviesApp/
├── 🚀 App/                    # App entry, ContentView
├── 🗄 Data/
│   ├── Local/                 # SwiftData storage (AppStore)
│   ├── Repositories/          # Repository implementations
│   └── Static/                # Static movie catalog
├── 💎 Domain/
│   ├── agent/                 # App Intents
│   ├── Models/                # Pure Swift models
│   ├── Repositories/          # Protocols
│   └── UseCases/              # Single-responsibility use cases
├── 🖥 Presentation/
│   ├── Components/            # Reusable SwiftUI components
│   ├── DI/                    # DI container
│   ├── Navigation/            # Route definitions
│   ├── Screens/               # Home, Explore, Details, Player, Spatial, MySpace
│   └── ViewModels/            # @Observable view models
├── 🎨 Theme/                  # Colors, typography, spatial environment
└── 📦 Resources/              # Info.plist, Localizable.xcstrings, ImageAssets
```

## 🧰 Tech Stack

| Layer | Tools |
|:---|:---|
| **UI** | SwiftUI, Observation (`@Observable`), WidgetKit |
| **Concurrency** | Swift 6 strict concurrency, actors, structured tasks |
| **Persistence** | SwiftData |
| **Media** | AVFoundation |
| **Casting** | Google Cast SDK |
| **Images** | Kingfisher |
| **Localization** | String Catalogs (`.xcstrings`) |
| **Testing** | XCTest — unit, ViewModel & UI test targets |

## 🚀 Getting Started

### Prerequisites

- **Xcode 16.0+** (project uses `objectVersion = 77`, iOS 17.0 SDK)
- An iPhone simulator or physical device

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

Run unit and UI tests natively through Xcode (`Cmd+U`), or:

```bash
xcodebuild test -scheme MoviesApp -destination 'platform=iOS Simulator,name=iPhone 17'
```

`Package.swift` is verification-only and declares no dependencies, so it is not a
substitute for the test above.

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
