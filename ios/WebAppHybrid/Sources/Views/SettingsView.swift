import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var configManager: ConfigManager
    @State private var customURL: String = ""
    @State private var showClearAlert = false

    var body: some View {
        NavigationStack {
            Form {
                // Current config section
                Section("Current Configuration") {
                    LabeledContent("App Title", value: configManager.config.appTitle)
                    LabeledContent("Web URL", value: configManager.config.webURL)
                    LabeledContent("Accent Color", value: configManager.config.accentColorHex)

                    HStack {
                        Text("Preview")
                        Spacer()
                        Circle()
                            .fill(configManager.config.accentColor)
                            .frame(width: 24, height: 24)
                    }
                }

                // Custom URL override
                Section {
                    TextField("Enter custom URL", text: $customURL)
                        .textContentType(.URL)
                        .keyboardType(.URL)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)

                    Button("Apply Custom URL") {
                        guard !customURL.isEmpty else { return }
                        var urlString = customURL
                        if !urlString.hasPrefix("http") {
                            urlString = "https://" + urlString
                        }
                        configManager.setCustomURL(urlString)
                    }
                    .disabled(customURL.isEmpty)

                    if configManager.customURL != nil {
                        Button("Clear Custom URL", role: .destructive) {
                            showClearAlert = true
                        }
                    }
                } header: {
                    Text("Custom URL Override")
                } footer: {
                    Text("Override the remote config URL with your own. This is stored locally on your device.")
                }

                // Features section
                Section("Enabled Features") {
                    ForEach(configManager.config.features) { feature in
                        Label(feature.title, systemImage: feature.icon)
                    }
                }

                // Refresh
                Section {
                    Button {
                        Task {
                            await configManager.fetchConfig()
                        }
                    } label: {
                        HStack {
                            Text("Refresh Configuration")
                            Spacer()
                            if configManager.isLoading {
                                ProgressView()
                            }
                        }
                    }
                    .disabled(configManager.isLoading)
                } footer: {
                    Text("Fetch the latest configuration from the server. The app appearance and content will update based on the remote config.")
                }

                // About
                Section("About") {
                    LabeledContent("Version", value: Bundle.main.appVersionString)
                    LabeledContent("Build", value: Bundle.main.buildNumberString)
                }
            }
            .navigationTitle("Settings")
            .alert("Clear Custom URL?", isPresented: $showClearAlert) {
                Button("Clear", role: .destructive) {
                    configManager.clearCustomURL()
                    customURL = ""
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("The app will revert to using the server-configured URL.")
            }
            .onAppear {
                customURL = configManager.customURL ?? ""
            }
        }
    }
}

// MARK: - Bundle extension
extension Bundle {
    var appVersionString: String {
        infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    var buildNumberString: String {
        infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }
}
