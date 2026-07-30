import SwiftUI
import WebKit

struct MoYuView: View {
    let controller: WindowController          // 🔑 普通属性，不再是 @ObservedObject
    
    @State private var isHovering = false
    @State private var hiddenOpacity: Double = 0.1   // 鼠标移开时的透明度
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.001)        // 透明占位，保证能接收鼠标事件
            
            WebViewContainer()
                .edgesIgnoringSafeArea(.all)
        }
        .onHover { hovering in
            isHovering = hovering
            applyHoverState(hovering: hovering)
        }
        .frame(minWidth: 600, minHeight: 200)
    }
    
    private func applyHoverState(hovering: Bool) {
        guard let window = controller.window else { return }
        if hovering {
            window.alphaValue = 1.0           // 移入：清晰可读
        } else {
            window.alphaValue = hiddenOpacity // 移出：变透明摸鱼
        }
    }
}

// WKWebView 的 SwiftUI 包装
struct WebViewContainer: NSViewRepresentable {
    func makeNSView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: config)
        
        if let url = URL(string: "https://weread.qq.com") {
            webView.load(URLRequest(url: url))
        }
        return webView
    }
    
    func updateNSView(_ nsView: WKWebView, context: Context) { }
}
