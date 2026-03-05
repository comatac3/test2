import SwiftUI

@MainActor
class ConfigManager: ObservableObject {
    @Published var config: AppConfig = .defaultConfig
    @Published var isLoading = false
    @Published var lastError: String?

    // MARK: - Remote Config URL
    // Change this to your server's config endpoint.
    // After App Store approval, update the JSON on your server
    // to change the app's appearance and behavior.
    private let configURL = "https://example.com/api/app-config.json"

    // MARK: - UserDefaults keys
    private let cachedConfigKey = "cachedAppConfig"
    private let customURLKey = "customWebURL"

    init() {
        loadCachedConfig()
    }

    // MARK: - Fetch remote config
    func fetchConfig() async {
        isLoading = true
        defer { isLoading = false }

        guard let url = URL(string: configURL) else {
            lastError = "Invalid config URL"
            return
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                lastError = "Server returned an error"
                return
            }

            let remoteConfig = try JSONDecoder().decode(AppConfig.self, from: data)
            config = applyLocalOverrides(to: remoteConfig)
            cacheConfig(data: data)
            lastError = nil
        } catch {
            lastError = "Using cached config: \(error.localizedDescription)"
            // Keep using cached/default config on failure
        }
    }

    // MARK: - Local overrides (user can override the URL in Settings)
    private func applyLocalOverrides(to remoteConfig: AppConfig) -> AppConfig {
        var result = remoteConfig
        if let customURL = UserDefaults.standard.string(forKey: customURLKey),
           !customURL.isEmpty {
            result.webURL = customURL
        }
        return result
    }

    func setCustomURL(_ url: String) {
        UserDefaults.standard.set(url, forKey: customURLKey)
        config.webURL = url
    }

    func clearCustomURL() {
        UserDefaults.standard.removeObject(forKey: customURLKey)
        // Revert to remote config URL
        loadCachedConfig()
    }

    var customURL: String? {
        UserDefaults.standard.string(forKey: customURLKey)
    }

    // MARK: - Cache management
    private func cacheConfig(data: Data) {
        UserDefaults.standard.set(data, forKey: cachedConfigKey)
    }

    private func loadCachedConfig() {
        guard let data = UserDefaults.standard.data(forKey: cachedConfigKey),
              let cached = try? JSONDecoder().decode(AppConfig.self, from: data) else {
            return
        }
        config = applyLocalOverrides(to: cached)
    }
}
