import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL
    @Binding var isLoading: Bool
    var bridge: WebViewBridge?

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()

        // Register JavaScript bridge
        if let bridge = bridge {
            config.userContentController.add(bridge, name: "nativeBridge")
        }

        // Inject helper JS so web pages can easily call native functions
        let js = """
        window.NativeApp = {
            updateTheme: function(colorHex) {
                window.webkit.messageHandlers.nativeBridge.postMessage({action: 'updateTheme', data: colorHex});
            },
            navigate: function(url) {
                window.webkit.messageHandlers.nativeBridge.postMessage({action: 'navigate', data: url});
            },
            share: function(text) {
                window.webkit.messageHandlers.nativeBridge.postMessage({action: 'share', data: text});
            },
            haptic: function() {
                window.webkit.messageHandlers.nativeBridge.postMessage({action: 'haptic', data: null});
            }
        };
        """
        let script = WKUserScript(source: js, injectionTime: .atDocumentEnd, forMainFrameOnly: false)
        config.userContentController.addUserScript(script)

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.allowsBackForwardNavigationGestures = true
        webView.scrollView.contentInsetAdjustmentBehavior = .automatic

        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        if webView.url != url {
            webView.load(request)
        }
    }

    class Coordinator: NSObject, WKNavigationDelegate {
        var parent: WebView

        init(_ parent: WebView) {
            self.parent = parent
        }

        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            parent.isLoading = true
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            parent.isLoading = false
        }

        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            parent.isLoading = false
        }
    }
}
