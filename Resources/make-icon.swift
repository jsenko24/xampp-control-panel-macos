import AppKit
let size: CGFloat = 1024
let img = NSImage(size: NSSize(width: size, height: size))
img.lockFocus()
let ctx = NSGraphicsContext.current!.cgContext
let inset: CGFloat = 100, w = size - 2*inset
let rect = CGRect(x: inset, y: inset, width: w, height: w)
let path = NSBezierPath(roundedRect: rect, xRadius: w*0.225, yRadius: w*0.225)
// cien
ctx.saveGState(); ctx.setShadow(offset: CGSize(width: 0, height: -14), blur: 30, color: NSColor.black.withAlphaComponent(0.35).cgColor)
NSColor.black.setFill(); path.fill(); ctx.restoreGState()
// gradient tla
NSGradient(colors: [NSColor(srgbRed: 1.00, green: 0.58, blue: 0.20, alpha: 1), NSColor(srgbRed: 0.93, green: 0.30, blue: 0.13, alpha: 1), NSColor(srgbRed: 0.62, green: 0.12, blue: 0.10, alpha: 1)], atLocations: [0, 0.55, 1], colorSpace: .sRGB)!.draw(in: path, angle: -70)
// polysk u gory
ctx.saveGState(); path.addClip()
let gloss = NSBezierPath(ovalIn: CGRect(x: inset - w*0.25, y: inset + w*0.52, width: w*1.5, height: w*0.9))
NSColor.white.withAlphaComponent(0.13).setFill(); gloss.fill(); ctx.restoreGState()
// znak X z dwoch zaokraglonych kresek
func stroke(_ a: CGPoint, _ b: CGPoint, _ lw: CGFloat, _ c: NSColor) { let p = NSBezierPath(); p.move(to: a); p.line(to: b); p.lineWidth = lw; p.lineCapStyle = .round; c.setStroke(); p.stroke() }
let cx = size/2, cy = size/2 + 40, r: CGFloat = 215
ctx.saveGState(); ctx.setShadow(offset: CGSize(width: 0, height: -8), blur: 18, color: NSColor.black.withAlphaComponent(0.30).cgColor)
stroke(CGPoint(x: cx - r, y: cy + r), CGPoint(x: cx + r, y: cy - r), 118, .white)
stroke(CGPoint(x: cx + r, y: cy + r), CGPoint(x: cx - r, y: cy - r), 118, NSColor.white.withAlphaComponent(0.92))
ctx.restoreGState()
// podpis
let para = NSMutableParagraphStyle(); para.alignment = .center
let attrs: [NSAttributedString.Key: Any] = [.font: NSFont.systemFont(ofSize: 92, weight: .heavy), .foregroundColor: NSColor.white.withAlphaComponent(0.95), .paragraphStyle: para, .kern: 6]
("XAMPP" as NSString).draw(in: CGRect(x: inset, y: inset + 62, width: w, height: 120), withAttributes: attrs)
img.unlockFocus()
let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
