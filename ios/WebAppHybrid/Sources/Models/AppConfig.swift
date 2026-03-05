import SwiftUI

struct AppConfig: Codable {
    var webURL: String
    var appTitle: String
    var accentColorHex: String
    var showHomeTab: Bool
    var showBrowseTab: Bool
    var showSettingsTab: Bool
    var homeTitle: String
    var homeSubtitle: String
    var features: [FeatureItem]

    struct FeatureItem: Codable, Identifiable {
        var id: String
        var title: String
        var icon: String
        var url: String
    }

    static let defaultConfig = AppConfig(
        webURL: "https://example.com",
        appTitle: "WebApp",
        accentColorHex: "#007AFF",
        showHomeTab: true,
        showBrowseTab: true,
        showSettingsTab: true,
        homeTitle: "Welcome",
        homeSubtitle: "Explore our content",
        features: [
            FeatureItem(id: "1", title: "Dashboard", icon: "chart.bar.fill", url: "https://example.com/dashboard"),
            FeatureItem(id: "2", title: "Profile", icon: "person.fill", url: "https://example.com/profile"),
            FeatureItem(id: "3", title: "Notifications", icon: "bell.fill", url: "https://example.com/notifications")
        ]
    )

    var accentColor: Color {
        Color(hex: accentColorHex) ?? .blue
    }
}

extension Color {
    init?(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        guard hexSanitized.count == 6,
              let hexNumber = UInt64(hexSanitized, radix: 16) else {
            return nil
        }

        let r = Double((hexNumber & 0xFF0000) >> 16) / 255.0
        let g = Double((hexNumber & 0x00FF00) >> 8) / 255.0
        let b = Double(hexNumber & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b)
    }
}
