import SwiftUI

@main
struct WebAppHybridApp: App {
    @StateObject private var configManager = ConfigManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(configManager)
                .task {
                    await configManager.fetchConfig()
                }
        }
    }
}
