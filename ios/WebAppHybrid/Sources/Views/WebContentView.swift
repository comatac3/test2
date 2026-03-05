import SwiftUI
import UIKit

struct WebContentView: View {
    @EnvironmentObject var configManager: ConfigManager
    @State private var isLoading = true
    @State private var shareText: String?
    @State private var showShareSheet = false
    @StateObject private var bridgeHandler = BridgeHandler()

    var body: some View {
        NavigationStack {
            ZStack {
                if let url = URL(string: configManager.config.webURL) {
                    WebView(url: url, isLoading: $isLoading, bridge: bridgeHandler.bridge)
                        .ignoresSafeArea(edges: .bottom)
                } else {
                    ContentUnavailableView(
                        "Invalid URL",
                        systemImage: "exclamationmark.triangle",
                        description: Text("The configured URL is not valid.")
                    )
                }

                if isLoading {
                    ProgressView()
                        .scaleEffect(1.2)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.ultraThinMaterial)
                }
            }
            .navigationTitle("Browse")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        // Force reload by toggling a state
                        isLoading = true
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
            }
        }
        .sheet(isPresented: $showShareSheet) {
            if let text = shareText {
                ShareSheet(items: [text])
            }
        }
        .onAppear {
            bridgeHandler.onShare = { text in
                shareText = text
                showShareSheet = true
            }
        }
    }
}

// MARK: - Bridge Handler
@MainActor
class BridgeHandler: ObservableObject {
    let bridge = WebViewBridge()
    var onShare: ((String) -> Void)?

    init() {
        bridge.delegate = self
    }
}

extension BridgeHandler: WebViewBridgeDelegate {
    nonisolated func bridgeDidRequestThemeUpdate(colorHex: String) {
        // Theme updates can be handled here
    }

    nonisolated func bridgeDidRequestNavigation(url: String) {
        guard let url = URL(string: url) else { return }
        Task { @MainActor in
            UIApplication.shared.open(url)
        }
    }

    nonisolated func bridgeDidRequestShare(text: String) {
        Task { @MainActor in
            self.onShare?(text)
        }
    }

    nonisolated func bridgeDidRequestHaptic() {
        Task { @MainActor in
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
        }
    }
}

// MARK: - Share Sheet
struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
