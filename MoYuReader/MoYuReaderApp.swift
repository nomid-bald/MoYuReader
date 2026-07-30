import SwiftUI

@main
struct MoYuReaderApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

// 🔑 普通容器类（不再写 : ObservableObject）
class WindowController {
    weak var window: NSWindow?
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    let controller = WindowController()
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        // 1. 把容器传给 View
        let contentView = MoYuView(controller: controller)
        
        // 2. 创建窗口
        window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 800, height: 300),
            styleMask: [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView],
            backing: .buffered, defer: false
        )
        
        // 3. 设置内容
        window.contentView = NSHostingView(rootView: contentView)
        
        // 4. 摸鱼配置
        window.title = "MoYu Reader"
        window.level = .floating
        window.collectionBehavior = [.canJoinAllSpaces]
        window.isOpaque = false
        window.backgroundColor = .clear
        
        // 5. 显示
        window.makeKeyAndOrderFront(nil)
        
        // 6. 🔑 把 window 塞进容器（hover 时 View 就能读到）
        controller.window = window
    }
}
