import AppKit

enum WebAssets {
    /// 打包后从 App 的 Resources 读取；用 `swift run` 开发时直接读源码目录，改完网页刷新即可。
    private static let sourceWebDir = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent().deletingLastPathComponent()
        .appendingPathComponent("Resources/web")

    private static let bundledIndex: Data? = Bundle.main.url(forResource: "index", withExtension: "html", subdirectory: "web")
        .flatMap { try? Data(contentsOf: $0) }

    static func indexHTML() -> Data {
        if let bundledIndex { return bundledIndex }
        return (try? Data(contentsOf: sourceWebDir.appendingPathComponent("index.html")))
            ?? Data("<h1>LanBox</h1><p>网页资源缺失。</p>".utf8)
    }

    static let touchIcon: Data = {
        if let url = Bundle.main.url(forResource: "touch-icon", withExtension: "png", subdirectory: "web"),
           let data = try? Data(contentsOf: url) { return data }
        return (try? Data(contentsOf: sourceWebDir.appendingPathComponent("touch-icon.png"))) ?? Data()
    }()

    // MARK: 标志

    private static func svg(_ name: String) -> String {
        let url = Bundle.main.url(forResource: name, withExtension: "svg", subdirectory: "web")
            ?? sourceWebDir.appendingPathComponent("\(name).svg")
        return (try? String(contentsOf: url, encoding: .utf8)) ?? ""
    }

    static let logoMaster = svg("logo")
    static let favicon = svg("favicon")

    @MainActor private static var logoCache: [Int: NSImage] = [:]

    /// App 内标志（16 pt 及以下使用与 Finder 小图标相同的简化版）。
    @MainActor static func logoImage(points: CGFloat) -> NSImage {
        let px = Int((points * 2).rounded())
        if let cached = logoCache[px] { return cached }
        let image = NSImage(data: Data((px <= 32 ? favicon : logoMaster).utf8)) ?? NSImage()
        image.size = NSSize(width: points, height: points)
        logoCache[px] = image
        return image
    }
}
