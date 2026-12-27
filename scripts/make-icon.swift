// 由 Resources/web 下的两份 SVG 生成 macOS App 图标、网页 touch icon 和预览图。
// 用法：swift scripts/make-icon.swift <输出目录>
import AppKit

let project = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
let out = URL(fileURLWithPath: CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : "build/icon")
let web = project.appendingPathComponent("Resources/web")
let master = try String(contentsOf: web.appendingPathComponent("logo.svg"), encoding: .utf8)
let compact = try String(contentsOf: web.appendingPathComponent("favicon.svg"), encoding: .utf8)

func bitmap(_ px: Int, draw: (CGContext, CGRect) -> Void) -> Data {
    let rep = NSBitmapImageRep(
        bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8,
        samplesPerPixel: 4, hasAlpha: true, isPlanar: false,
        colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0
    )!
    NSGraphicsContext.saveGraphicsState()
    defer { NSGraphicsContext.restoreGraphicsState() }
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let ctx = NSGraphicsContext.current!.cgContext
    ctx.interpolationQuality = .high
    draw(ctx, CGRect(x: 0, y: 0, width: px, height: px))
    return rep.representation(using: .png, properties: [:])!
}

/// macOS 图标：按系统模板四周留 9.8%，加一层紧凑投影。
func macIcon(_ px: Int) -> Data {
    bitmap(px) { ctx, rect in
        let side = CGFloat(px)
        let inset = px <= 32 ? floor(side * 0.098) : side * 0.098
        let tile = rect.insetBy(dx: inset, dy: inset)
        let art = NSImage(data: Data((px <= 32 ? compact : master).utf8))!
        ctx.saveGState()
        ctx.setShadow(offset: CGSize(width: 0, height: -side * 0.01), blur: side * 0.02,
                      color: NSColor.black.withAlphaComponent(0.28).cgColor)
        art.draw(in: tile)
        ctx.restoreGState()
    }
}

/// iOS 主屏图标会自己裁圆角，需要不透明的满版方图。
func touchIcon(_ px: Int) -> Data {
    bitmap(px) { _, rect in
        let square = master
            .replacingOccurrences(of: #"rx="29""#, with: #"rx="0""#)
            .replacingOccurrences(of: #"<g id="bevel">[\s\S]*?</g>"#, with: "", options: .regularExpression)
        NSImage(data: Data(square.utf8))!.draw(in: rect)
    }
}

let iconset = out.appendingPathComponent("AppIcon.iconset")
try FileManager.default.createDirectory(at: iconset, withIntermediateDirectories: true)
for size in [16, 32, 128, 256, 512] {
    try macIcon(size).write(to: iconset.appendingPathComponent("icon_\(size)x\(size).png"))
    try macIcon(size * 2).write(to: iconset.appendingPathComponent("icon_\(size)x\(size)@2x.png"))
}
try macIcon(1024).write(to: out.appendingPathComponent("AppIcon.png"))
try touchIcon(180).write(to: out.appendingPathComponent("touch-icon.png"))
print("ok")
