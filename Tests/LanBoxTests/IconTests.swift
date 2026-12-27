import AppKit
import XCTest
@testable import LanBox

final class IconTests: XCTestCase {
    func testAppAndBrowserArtworkCanBeDecoded() async throws {
        try await MainActor.run {
            for svg in [WebAssets.logoMaster, WebAssets.favicon] {
                let image = try XCTUnwrap(NSImage(data: Data(svg.utf8)))
                XCTAssertTrue(image.isValid)
                XCTAssertEqual(image.size.width, image.size.height)
            }
            XCTAssertNotEqual(WebAssets.logoMaster, WebAssets.favicon)
            for size: CGFloat in [16, 28, 30, 34] {
                let image = WebAssets.logoImage(points: size)
                XCTAssertEqual(image.size, NSSize(width: size, height: size))
                XCTAssertTrue(image.isValid)
            }
        }
    }

    func testMenuBarTemplatesMatchPreviewArtwork() async throws {
        let icons = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
            .deletingLastPathComponent().deletingLastPathComponent().appendingPathComponent("Resources/icons")
        try await MainActor.run {
            for open in [false, true] {
                let name = open ? "menubar-open.svg" : "menubar-closed.svg"
                let preview = try String(contentsOf: icons.appendingPathComponent(name), encoding: .utf8)
                XCTAssertEqual(BoxStatusIcon.svg(open: open), preview.trimmingCharacters(in: .whitespacesAndNewlines))
                let image = BoxStatusIcon.image(isOpen: open)
                XCTAssertTrue(image.isTemplate)
                XCTAssertTrue(image.isValid)
                XCTAssertEqual(image.size, NSSize(width: 22, height: 22))
                XCTAssertNotNil(image.tiffRepresentation)
            }
            XCTAssertNotEqual(BoxStatusIcon.closed.tiffRepresentation, BoxStatusIcon.open.tiffRepresentation)
        }
    }
}
