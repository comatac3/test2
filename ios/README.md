# WebAppHybrid - iOS Hybrid WebView App

A SwiftUI iOS app that combines native screens with WKWebView. The app's content and appearance can be updated remotely via a server-side JSON config — no App Store re-submission needed.

## Architecture

```
ios/WebAppHybrid/
├── Sources/
│   ├── App/
│   │   ├── WebAppHybridApp.swift   # App entry point
│   │   └── ContentView.swift       # TabView with 3 tabs
│   ├── Models/
│   │   └── AppConfig.swift         # Config model + Color helper
│   ├── Services/
│   │   ├── ConfigManager.swift     # Fetches & caches remote config
│   │   └── WebViewBridge.swift     # JS-to-native communication
│   └── Views/
│       ├── HomeView.swift          # Native home screen with feature cards
│       ├── WebContentView.swift    # WKWebView browser tab
│       ├── WebView.swift           # UIViewRepresentable WebView wrapper
│       └── SettingsView.swift      # Settings with URL override
├── Resources/
│   └── Info.plist
└── Package.swift
```

## How It Works

### Remote Configuration
On launch, the app fetches a JSON config from your server:

```json
{
    "webURL": "https://your-site.com",
    "appTitle": "My App",
    "accentColorHex": "#F27A40",
    "homeTitle": "Welcome",
    "homeSubtitle": "Explore our content",
    "features": [...]
}
```

To change the app's appearance after App Store approval:
1. Update the JSON file on your server
2. Users get the new config on next app launch

### JavaScript Bridge
Web pages can communicate with the native app:

```javascript
// From your web page:
window.NativeApp.updateTheme('#FF0000');
window.NativeApp.navigate('https://example.com');
window.NativeApp.share('Check this out!');
window.NativeApp.haptic();
```

## Setup

### 1. Create Xcode Project
1. Open Xcode → File → New → Project → iOS App
2. Choose SwiftUI as the interface
3. Copy the `Sources/` files into your project
4. Add `Info.plist` to the project

### 2. Configure Your Server
1. Host the `server-config-example.json` on your web server
2. Update `ConfigManager.swift` line 14 with your config URL:
   ```swift
   private let configURL = "https://your-server.com/api/app-config.json"
   ```

### 3. Build & Run
- Target: iOS 16+
- No external dependencies required

## Updating After App Store Approval

1. **Change web content**: Update your website at the URL specified in the config
2. **Change app appearance**: Modify the JSON config on your server (colors, titles, features)
3. **Add new sections**: Add new feature items to the `features` array in the config
4. **Change the URL entirely**: Update `webURL` in the server config

The app caches the config locally, so it works offline with the last-known config.
