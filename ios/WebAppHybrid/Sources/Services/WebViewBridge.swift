import WebKit

/// Handles JavaScript-to-native communication.
/// Web pages can call: window.webkit.messageHandlers.nativeBridge.postMessage({action: "...", data: ...})
class WebViewBridge: NSObject, WKScriptMessageHandler {
    weak var delegate: WebViewBridgeDelegate?

    func userContentController(
        _ userContentController: WKUserContentController,
        didReceive message: WKScriptMessage
    ) {
        guard let body = message.body as? [String: Any],
              let action = body["action"] as? String else {
            return
        }

        let data = body["data"]

        switch action {
        case "updateTheme":
            if let colorHex = data as? String {
                delegate?.bridgeDidRequestThemeUpdate(colorHex: colorHex)
            }
        case "navigate":
            if let url = data as? String {
                delegate?.bridgeDidRequestNavigation(url: url)
            }
        case "share":
            if let text = data as? String {
                delegate?.bridgeDidRequestShare(text: text)
            }
        case "haptic":
            delegate?.bridgeDidRequestHaptic()
        default:
            break
        }
    }
}

protocol WebViewBridgeDelegate: AnyObject {
    func bridgeDidRequestThemeUpdate(colorHex: String)
    func bridgeDidRequestNavigation(url: String)
    func bridgeDidRequestShare(text: String)
    func bridgeDidRequestHaptic()
}
