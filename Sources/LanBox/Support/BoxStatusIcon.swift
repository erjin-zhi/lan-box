import AppKit

/// 22 pt 单色模板。篮筐保持不动，展开面板时文件变为实心，左侧出现两条投送轨迹。
@MainActor
enum BoxStatusIcon {
    static let closed = make(open: false)
    static let open = make(open: true)

    static func image(isOpen: Bool) -> NSImage { isOpen ? open : closed }

    /// Resources/icons/menubar-{closed,open}.svg 和对应的 PNG 预览均由这里导出。
    static func svg(open: Bool) -> String {
        let file = open ? """
            <path fill="currentColor" stroke="none" d="M5.75 11.5L8.1 3.25Q8.5 1.5 10.25 1.9L13.8 2.85L12.95 6Q12.5 7.8 14.3 8.25L17.5 9.15L16.7 11.5Z M15 3.35L17.55 7.85L14.75 7.1Q14 6.9 14.2 6.15Z"/>
            <path stroke-width="1.5" d="M2.5 4L5 4.67M3.25 7L4.25 7.25"/>
          """ : """
            <path stroke-width="1.5" d="M6.5 11L8.5 3.4Q8.8 2.1 10.1 2.5L14.5 3.7L17 8L16 11.5"/>
            <path fill="currentColor" stroke="none" d="M14 3.15L13.3 5.7Q13 7.3 14.4 7.6L17.45 8.4Z"/>
          """

        return """
        <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 22 22" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round">
        \(file)
          <path stroke-width="1.3" d="M4 11Q6 14.5 6 19.5L11 15.5L16 19.5Q16 14.5 18 11M6 11L11 15.5L16 11M5.5 14.8L11 19.5L16.5 14.8"/>
          <path stroke-width="2" d="M3 11Q11 12 19 11"/>
        </svg>
        """
    }

    private static func make(open: Bool) -> NSImage {
        let image = NSImage(data: Data(svg(open: open).utf8)) ?? NSImage(size: NSSize(width: 22, height: 22))
        image.isTemplate = true
        image.setName(open ? "LanBox.MenuBar.Open" : "LanBox.MenuBar.Closed")
        image.accessibilityDescription = open ? "LanBox，共享面板已打开" : "LanBox，共享面板已关闭"
        return image
    }
}
