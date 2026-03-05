import SwiftUI

struct HomeView: View {
    @EnvironmentObject var configManager: ConfigManager

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Hero section
                    VStack(spacing: 8) {
                        Image(systemName: "globe")
                            .font(.system(size: 60))
                            .foregroundStyle(configManager.config.accentColor)
                            .padding(.bottom, 8)

                        Text(configManager.config.homeTitle)
                            .font(.largeTitle.bold())

                        Text(configManager.config.homeSubtitle)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.top, 20)

                    // Feature cards
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: 16) {
                        ForEach(configManager.config.features) { feature in
                            NavigationLink {
                                FeatureWebView(feature: feature)
                            } label: {
                                FeatureCard(
                                    title: feature.title,
                                    icon: feature.icon,
                                    accentColor: configManager.config.accentColor
                                )
                            }
                        }
                    }
                    .padding(.horizontal)

                    // Status indicator
                    if configManager.isLoading {
                        HStack(spacing: 8) {
                            ProgressView()
                            Text("Updating config...")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }

                    if let error = configManager.lastError {
                        Label(error, systemImage: "info.circle")
                            .font(.caption)
                            .foregroundStyle(.orange)
                            .padding(.horizontal)
                    }
                }
                .padding(.bottom, 32)
            }
            .navigationTitle(configManager.config.appTitle)
            .refreshable {
                await configManager.fetchConfig()
            }
        }
    }
}

// MARK: - Feature Card
struct FeatureCard: View {
    let title: String
    let icon: String
    let accentColor: Color

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title)
                .foregroundStyle(accentColor)

            Text(title)
                .font(.subheadline.weight(.medium))
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(.quaternary, lineWidth: 1)
        )
    }
}

// MARK: - Feature Web View (opens a specific feature URL)
struct FeatureWebView: View {
    @EnvironmentObject var configManager: ConfigManager
    let feature: AppConfig.FeatureItem
    @State private var isLoading = true

    var body: some View {
        ZStack {
            if let url = URL(string: feature.url) {
                WebView(url: url, isLoading: $isLoading)
                    .ignoresSafeArea(edges: .bottom)
            }

            if isLoading {
                ProgressView()
                    .scaleEffect(1.2)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(.ultraThinMaterial)
            }
        }
        .navigationTitle(feature.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
