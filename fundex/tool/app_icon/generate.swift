// Run from fundex: rtk proxy swift tool/app_icon/generate.swift
import AppKit
import ImageIO
import UniformTypeIdentifiers

let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
    .deletingLastPathComponent().deletingLastPathComponent()
let fm = FileManager.default
let rgb = CGColorSpace(name: CGColorSpace.sRGB)!
let svg = try String(contentsOf: root.appendingPathComponent("tool/app_icon/source.svg"), encoding: .utf8)
let logo = NSImage(data: Data(svg.replacingOccurrences(of: "#4C0679", with: "#FFFFFF").utf8))!

func canvas(_ size: Int, alpha: Bool) -> CGContext {
    CGContext(data: nil, width: size, height: size, bitsPerComponent: 8,
        bytesPerRow: size * 4, space: rgb,
        bitmapInfo: (alpha ? CGImageAlphaInfo.premultipliedLast : .noneSkipLast).rawValue)!
}

func color(_ hex: Int, _ alpha: CGFloat = 1) -> CGColor {
    let components = [16, 8, 0].map { CGFloat((hex >> $0) & 255) / 255 } + [alpha]
    return CGColor(colorSpace: rgb, components: components)!
}

enum Layer { case tile, background, foreground }

// Render the same artwork at high resolution for each platform. Android's
// adaptive viewport is the central 72 dp of a 108 dp layer.
func artwork(_ layer: Layer) -> CGImage {
    let size = 2048
    let side = CGFloat(size)
    let ctx = canvas(size, alpha: layer == .foreground)
    let visible = layer == .tile ? side : side * 72 / 108
    let inset = (side - visible) / 2
    if layer != .foreground {
        let gradient = CGGradient(colorsSpace: rgb, colors: [
            color(0x9652C2), color(0x7933A6), color(0x641F92),
            color(0x51137B), color(0x3A0560)
        ] as CFArray, locations: [0, 0.305, 0.52, 0.74, 1])!
        ctx.drawLinearGradient(gradient, start: CGPoint(x: 0, y: side - inset),
            end: CGPoint(x: 0, y: inset), options: [.drawsBeforeStartLocation, .drawsAfterEndLocation])
        let light = CGGradient(colorsSpace: rgb, colors: [
            color(0xFFFFFF, 0.21), color(0xFFFFFF, 0.085), color(0xFFFFFF, 0)
        ] as CFArray, locations: [0, 0.5, 1])!
        let center = CGPoint(x: inset + visible * 0.29, y: side - inset - visible * 0.045)
        ctx.drawRadialGradient(light, startCenter: center, startRadius: 0,
            endCenter: center, endRadius: visible * 0.74, options: [])
    }
    if layer != .background {
        // The SVG has a 25-unit margin around its 100-unit-high mark.
        let height = visible * 0.645 * 1.5
        let width = height * logo.size.width / logo.size.height
        let rect = CGRect(x: (side - width) / 2, y: (side - height) / 2, width: width, height: height)
        let mark = canvas(size, alpha: true)
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(cgContext: mark, flipped: false)
        logo.draw(in: rect)
        NSGraphicsContext.restoreGraphicsState()
        ctx.setShadow(offset: CGSize(width: 0, height: -visible * 0.018),
            blur: visible * 0.045, color: color(0x150022, 0.68))
        ctx.draw(mark.makeImage()!, in: CGRect(x: 0, y: 0, width: side, height: side))
    }
    return ctx.makeImage()!
}

func render(_ image: CGImage, size: Int, alpha: Bool = false, to url: URL) throws {
    let context = canvas(size, alpha: alpha)
    context.interpolationQuality = .high
    context.draw(image, in: CGRect(x: 0, y: 0, width: size, height: size))
    try fm.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)
    let destination = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil)!
    CGImageDestinationAddImage(destination, context.makeImage()!, nil)
    guard CGImageDestinationFinalize(destination) else { fatalError("Failed writing \(url.path)") }
}

let tile = artwork(.tile)
let catalog = root.appendingPathComponent("ios/Runner/Assets.xcassets/AppIcon.appiconset")
let json = try JSONSerialization.jsonObject(with: Data(contentsOf: catalog.appendingPathComponent("Contents.json"))) as! [String: Any]
let entries = json["images"] as! [[String: Any]]
var generated = Set<String>()
for item in entries {
    guard let filename = item["filename"] as? String, generated.insert(filename).inserted else { continue }
    let points = Double((item["size"] as! String).components(separatedBy: "x")[0])!
    let scale = Double((item["scale"] as! String).replacingOccurrences(of: "x", with: ""))!
    try render(tile, size: Int((points * scale).rounded()), to: catalog.appendingPathComponent(filename))
}
let res = root.appendingPathComponent("android/app/src/main/res")
let background = artwork(.background)
let foreground = artwork(.foreground)
let densities: [(String, Int, Int)] = [
    ("mdpi", 48, 108), ("hdpi", 72, 162), ("xhdpi", 96, 216),
    ("xxhdpi", 144, 324), ("xxxhdpi", 192, 432)
]
for (density, legacy, adaptive) in densities {
    let folder = res.appendingPathComponent("mipmap-\(density)")
    try render(tile, size: legacy, to: folder.appendingPathComponent("ic_launcher.png"))
    try render(background, size: adaptive, to: folder.appendingPathComponent("ic_launcher_background.png"))
    try render(foreground, size: adaptive, alpha: true, to: folder.appendingPathComponent("ic_launcher_foreground.png"))
}
print("Generated \(generated.count) iOS icons and \(densities.count) Android icon sets.")
