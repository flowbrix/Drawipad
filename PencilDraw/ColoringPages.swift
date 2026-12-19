import Foundation
import UIKit

struct ColoringPage: Identifiable {
    let id: String
    let name: String
    let emoji: String
    let render: (CGSize) -> UIImage

    func image(size: CGSize) -> UIImage {
        render(size)
    }
}

class ColoringPages {
    static let all: [ColoringPage] = [
        ColoringPage(id: "house", name: "Maison", emoji: "🏠", render: renderHouse),
        ColoringPage(id: "flower", name: "Fleur", emoji: "🌸", render: renderFlower),
        ColoringPage(id: "fish", name: "Poisson", emoji: "🐟", render: renderFish),
        ColoringPage(id: "star", name: "Étoile", emoji: "⭐", render: renderStar),
        ColoringPage(id: "car", name: "Voiture", emoji: "🚗", render: renderCar),
        ColoringPage(id: "cat", name: "Chat", emoji: "🐱", render: renderCat),
        ColoringPage(id: "rainbow", name: "Arc-en-ciel", emoji: "🌈", render: renderRainbow),
        ColoringPage(id: "rocket", name: "Fusée", emoji: "🚀", render: renderRocket),
    ]

    static func page(byId id: String) -> ColoringPage? {
        all.first { $0.id == id }
    }

    // MARK: - Drawing Helpers

    private static func makeRenderer(size: CGSize, draw: (CGContext, CGSize) -> Void) -> UIImage {
        let renderer = UIGraphicsImageRenderer(size: size)
        return renderer.image { context in
            UIColor.clear.setFill()
            context.fill(CGRect(origin: .zero, size: size))
            draw(context.cgContext, size)
        }
    }

    private static func setupContext(_ ctx: CGContext) {
        ctx.setStrokeColor(UIColor.black.cgColor)
        ctx.setLineWidth(4)
        ctx.setLineCap(.round)
        ctx.setLineJoin(.round)
    }

    // MARK: - Maison

    private static func renderHouse(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height

            // House body
            ctx.stroke(CGRect(x: w * 0.25, y: h * 0.4, width: w * 0.5, height: h * 0.45))

            // Roof
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.2, y: h * 0.4))
            ctx.addLine(to: CGPoint(x: w * 0.5, y: h * 0.15))
            ctx.addLine(to: CGPoint(x: w * 0.8, y: h * 0.4))
            ctx.closePath()
            ctx.strokePath()

            // Door
            ctx.stroke(CGRect(x: w * 0.44, y: h * 0.62, width: w * 0.12, height: h * 0.23))

            // Window left
            ctx.stroke(CGRect(x: w * 0.3, y: h * 0.48, width: w * 0.1, height: h * 0.1))
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.35, y: h * 0.48))
            ctx.addLine(to: CGPoint(x: w * 0.35, y: h * 0.58))
            ctx.move(to: CGPoint(x: w * 0.3, y: h * 0.53))
            ctx.addLine(to: CGPoint(x: w * 0.4, y: h * 0.53))
            ctx.strokePath()

            // Window right
            ctx.stroke(CGRect(x: w * 0.6, y: h * 0.48, width: w * 0.1, height: h * 0.1))
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.65, y: h * 0.48))
            ctx.addLine(to: CGPoint(x: w * 0.65, y: h * 0.58))
            ctx.move(to: CGPoint(x: w * 0.6, y: h * 0.53))
            ctx.addLine(to: CGPoint(x: w * 0.7, y: h * 0.53))
            ctx.strokePath()

            // Sun
            ctx.strokeEllipse(in: CGRect(x: w * 0.78, y: h * 0.05, width: w * 0.12, height: w * 0.12))
            for i in 0..<8 {
                let angle = CGFloat(i) * .pi / 4
                let cx = w * 0.84
                let cy = h * 0.05 + w * 0.06
                let r1 = w * 0.07
                let r2 = w * 0.1
                ctx.beginPath()
                ctx.move(to: CGPoint(x: cx + cos(angle) * r1, y: cy + sin(angle) * r1))
                ctx.addLine(to: CGPoint(x: cx + cos(angle) * r2, y: cy + sin(angle) * r2))
                ctx.strokePath()
            }

            // Ground
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.1, y: h * 0.85))
            ctx.addLine(to: CGPoint(x: w * 0.9, y: h * 0.85))
            ctx.strokePath()

            // Tree trunk
            ctx.stroke(CGRect(x: w * 0.08, y: h * 0.65, width: w * 0.04, height: h * 0.2))
            // Tree top
            ctx.strokeEllipse(in: CGRect(x: w * 0.04, y: h * 0.5, width: w * 0.12, height: h * 0.18))
        }
    }

    // MARK: - Fleur

    private static func renderFlower(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height
            let cx = w * 0.5
            let cy = h * 0.35

            // Petals
            for i in 0..<6 {
                let angle = CGFloat(i) * .pi / 3
                let petalCx = cx + cos(angle) * w * 0.12
                let petalCy = cy + sin(angle) * w * 0.12
                ctx.strokeEllipse(in: CGRect(x: petalCx - w * 0.07, y: petalCy - w * 0.07, width: w * 0.14, height: w * 0.14))
            }

            // Center
            ctx.strokeEllipse(in: CGRect(x: cx - w * 0.06, y: cy - w * 0.06, width: w * 0.12, height: w * 0.12))

            // Stem
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx, y: cy + w * 0.06))
            ctx.addLine(to: CGPoint(x: cx, y: h * 0.85))
            ctx.strokePath()

            // Leaf left
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx, y: h * 0.6))
            ctx.addQuadCurve(
                to: CGPoint(x: cx - w * 0.15, y: h * 0.55),
                control: CGPoint(x: cx - w * 0.08, y: h * 0.52)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: cx, y: h * 0.65),
                control: CGPoint(x: cx - w * 0.08, y: h * 0.65)
            )
            ctx.strokePath()

            // Leaf right
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx, y: h * 0.7))
            ctx.addQuadCurve(
                to: CGPoint(x: cx + w * 0.15, y: h * 0.65),
                control: CGPoint(x: cx + w * 0.08, y: h * 0.62)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: cx, y: h * 0.75),
                control: CGPoint(x: cx + w * 0.08, y: h * 0.75)
            )
            ctx.strokePath()

            // Ground
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.2, y: h * 0.85))
            ctx.addLine(to: CGPoint(x: w * 0.8, y: h * 0.85))
            ctx.strokePath()
        }
    }

    // MARK: - Poisson

    private static func renderFish(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height

            // Body
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.2, y: h * 0.5))
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.6, y: h * 0.3),
                control: CGPoint(x: w * 0.35, y: h * 0.25)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.7, y: h * 0.5),
                control: CGPoint(x: w * 0.7, y: h * 0.35)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.6, y: h * 0.7),
                control: CGPoint(x: w * 0.7, y: h * 0.65)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.2, y: h * 0.5),
                control: CGPoint(x: w * 0.35, y: h * 0.75)
            )
            ctx.closePath()
            ctx.strokePath()

            // Tail
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.7, y: h * 0.5))
            ctx.addLine(to: CGPoint(x: w * 0.85, y: h * 0.35))
            ctx.addLine(to: CGPoint(x: w * 0.82, y: h * 0.5))
            ctx.addLine(to: CGPoint(x: w * 0.85, y: h * 0.65))
            ctx.closePath()
            ctx.strokePath()

            // Eye
            ctx.strokeEllipse(in: CGRect(x: w * 0.3, y: h * 0.42, width: w * 0.04, height: w * 0.04))
            ctx.fillEllipse(in: CGRect(x: w * 0.32, y: h * 0.44, width: w * 0.015, height: w * 0.015))

            // Mouth
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.2, y: h * 0.5))
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.25, y: h * 0.55),
                control: CGPoint(x: w * 0.21, y: h * 0.54)
            )
            ctx.strokePath()

            // Fin top
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.45, y: h * 0.32))
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.55, y: h * 0.32),
                control: CGPoint(x: w * 0.5, y: h * 0.22)
            )
            ctx.strokePath()

            // Scales
            for row in 0..<3 {
                for col in 0..<3 {
                    let sx = w * (0.38 + CGFloat(col) * 0.08)
                    let sy = h * (0.42 + CGFloat(row) * 0.08)
                    ctx.beginPath()
                    ctx.addArc(
                        center: CGPoint(x: sx, y: sy),
                        radius: w * 0.03,
                        startAngle: 0,
                        endAngle: .pi,
                        clockwise: true
                    )
                    ctx.strokePath()
                }
            }

            // Bubbles
            ctx.strokeEllipse(in: CGRect(x: w * 0.1, y: h * 0.25, width: w * 0.04, height: w * 0.04))
            ctx.strokeEllipse(in: CGRect(x: w * 0.06, y: h * 0.15, width: w * 0.03, height: w * 0.03))
            ctx.strokeEllipse(in: CGRect(x: w * 0.12, y: h * 0.1, width: w * 0.025, height: w * 0.025))
        }
    }

    // MARK: - Étoile

    private static func renderStar(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height
            let cx = w * 0.5
            let cy = h * 0.45
            let outerR = w * 0.3
            let innerR = w * 0.12

            ctx.beginPath()
            for i in 0..<10 {
                let angle = CGFloat(i) * .pi / 5 - .pi / 2
                let r = i % 2 == 0 ? outerR : innerR
                let x = cx + cos(angle) * r
                let y = cy + sin(angle) * r
                if i == 0 {
                    ctx.move(to: CGPoint(x: x, y: y))
                } else {
                    ctx.addLine(to: CGPoint(x: x, y: y))
                }
            }
            ctx.closePath()
            ctx.strokePath()

            // Small stars around
            for (sx, sy, sr) in [(0.15, 0.15, 0.04), (0.82, 0.2, 0.03), (0.2, 0.75, 0.035), (0.78, 0.7, 0.045)] {
                drawSmallStar(ctx, cx: w * sx, cy: h * sy, radius: w * sr)
            }

            // Ground
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.1, y: h * 0.88))
            ctx.addLine(to: CGPoint(x: w * 0.9, y: h * 0.88))
            ctx.strokePath()
        }
    }

    private static func drawSmallStar(_ ctx: CGContext, cx: CGFloat, cy: CGFloat, radius: CGFloat) {
        ctx.beginPath()
        for i in 0..<10 {
            let angle = CGFloat(i) * .pi / 5 - .pi / 2
            let r = i % 2 == 0 ? radius : radius * 0.4
            let x = cx + cos(angle) * r
            let y = cy + sin(angle) * r
            if i == 0 {
                ctx.move(to: CGPoint(x: x, y: y))
            } else {
                ctx.addLine(to: CGPoint(x: x, y: y))
            }
        }
        ctx.closePath()
        ctx.strokePath()
    }

    // MARK: - Voiture

    private static func renderCar(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height

            // Car body
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.1, y: h * 0.65))
            ctx.addLine(to: CGPoint(x: w * 0.15, y: h * 0.5))
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.3, y: h * 0.42),
                control: CGPoint(x: w * 0.2, y: h * 0.42)
            )
            ctx.addLine(to: CGPoint(x: w * 0.35, y: h * 0.3))
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.65, y: h * 0.3),
                control: CGPoint(x: w * 0.5, y: h * 0.25)
            )
            ctx.addLine(to: CGPoint(x: w * 0.7, y: h * 0.42))
            ctx.addQuadCurve(
                to: CGPoint(x: w * 0.85, y: h * 0.5),
                control: CGPoint(x: w * 0.8, y: h * 0.42)
            )
            ctx.addLine(to: CGPoint(x: w * 0.9, y: h * 0.65))
            ctx.closePath()
            ctx.strokePath()

            // Windows
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.38, y: h * 0.4))
            ctx.addLine(to: CGPoint(x: w * 0.4, y: h * 0.32))
            ctx.addLine(to: CGPoint(x: w * 0.48, y: h * 0.32))
            ctx.addLine(to: CGPoint(x: w * 0.48, y: h * 0.4))
            ctx.closePath()
            ctx.strokePath()

            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.52, y: h * 0.4))
            ctx.addLine(to: CGPoint(x: w * 0.52, y: h * 0.32))
            ctx.addLine(to: CGPoint(x: w * 0.6, y: h * 0.32))
            ctx.addLine(to: CGPoint(x: w * 0.65, y: h * 0.4))
            ctx.closePath()
            ctx.strokePath()

            // Wheels
            ctx.strokeEllipse(in: CGRect(x: w * 0.2, y: h * 0.6, width: w * 0.12, height: w * 0.12))
            ctx.strokeEllipse(in: CGRect(x: w * 0.26, y: h * 0.66, width: w * 0.04, height: w * 0.04))
            ctx.strokeEllipse(in: CGRect(x: w * 0.68, y: h * 0.6, width: w * 0.12, height: w * 0.12))
            ctx.strokeEllipse(in: CGRect(x: w * 0.74, y: h * 0.66, width: w * 0.04, height: w * 0.04))

            // Door line
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.5, y: h * 0.42))
            ctx.addLine(to: CGPoint(x: w * 0.5, y: h * 0.62))
            ctx.strokePath()

            // Handle
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.45, y: h * 0.5))
            ctx.addLine(to: CGPoint(x: w * 0.48, y: h * 0.5))
            ctx.strokePath()

            // Headlight
            ctx.strokeEllipse(in: CGRect(x: w * 0.85, y: h * 0.52, width: w * 0.04, height: h * 0.04))

            // Road
            ctx.beginPath()
            ctx.move(to: CGPoint(x: 0, y: h * 0.78))
            ctx.addLine(to: CGPoint(x: w, y: h * 0.78))
            ctx.strokePath()
            ctx.setLineDash(phase: 0, lengths: [20, 15])
            ctx.beginPath()
            ctx.move(to: CGPoint(x: 0, y: h * 0.88))
            ctx.addLine(to: CGPoint(x: w, y: h * 0.88))
            ctx.strokePath()
            ctx.setLineDash(phase: 0, lengths: [])
        }
    }

    // MARK: - Chat

    private static func renderCat(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height
            let cx = w * 0.5
            let cy = h * 0.45

            // Head
            ctx.strokeEllipse(in: CGRect(x: cx - w * 0.2, y: cy - w * 0.18, width: w * 0.4, height: w * 0.36))

            // Ears
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx - w * 0.18, y: cy - w * 0.12))
            ctx.addLine(to: CGPoint(x: cx - w * 0.22, y: cy - w * 0.3))
            ctx.addLine(to: CGPoint(x: cx - w * 0.06, y: cy - w * 0.2))
            ctx.closePath()
            ctx.strokePath()

            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx + w * 0.18, y: cy - w * 0.12))
            ctx.addLine(to: CGPoint(x: cx + w * 0.22, y: cy - w * 0.3))
            ctx.addLine(to: CGPoint(x: cx + w * 0.06, y: cy - w * 0.2))
            ctx.closePath()
            ctx.strokePath()

            // Eyes
            ctx.strokeEllipse(in: CGRect(x: cx - w * 0.12, y: cy - w * 0.06, width: w * 0.06, height: h * 0.04))
            ctx.strokeEllipse(in: CGRect(x: cx + w * 0.06, y: cy - w * 0.06, width: w * 0.06, height: h * 0.04))
            ctx.fillEllipse(in: CGRect(x: cx - w * 0.1, y: cy - w * 0.04, width: w * 0.02, height: h * 0.02))
            ctx.fillEllipse(in: CGRect(x: cx + w * 0.08, y: cy - w * 0.04, width: w * 0.02, height: h * 0.02))

            // Nose
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx - w * 0.02, y: cy + h * 0.04))
            ctx.addLine(to: CGPoint(x: cx + w * 0.02, y: cy + h * 0.04))
            ctx.addLine(to: CGPoint(x: cx, y: cy + h * 0.07))
            ctx.closePath()
            ctx.strokePath()

            // Mouth
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx, y: cy + h * 0.07))
            ctx.addQuadCurve(to: CGPoint(x: cx - w * 0.05, y: cy + h * 0.1), control: CGPoint(x: cx - w * 0.02, y: cy + h * 0.1))
            ctx.move(to: CGPoint(x: cx, y: cy + h * 0.07))
            ctx.addQuadCurve(to: CGPoint(x: cx + w * 0.05, y: cy + h * 0.1), control: CGPoint(x: cx + w * 0.02, y: cy + h * 0.1))
            ctx.strokePath()

            // Whiskers left
            for i in 0..<3 {
                let wy = cy + h * (0.02 + CGFloat(i) * 0.03)
                ctx.beginPath()
                ctx.move(to: CGPoint(x: cx - w * 0.08, y: wy))
                ctx.addLine(to: CGPoint(x: cx - w * 0.25, y: wy - h * 0.02 + CGFloat(i) * h * 0.02))
                ctx.strokePath()
            }

            // Whiskers right
            for i in 0..<3 {
                let wy = cy + h * (0.02 + CGFloat(i) * 0.03)
                ctx.beginPath()
                ctx.move(to: CGPoint(x: cx + w * 0.08, y: wy))
                ctx.addLine(to: CGPoint(x: cx + w * 0.25, y: wy - h * 0.02 + CGFloat(i) * h * 0.02))
                ctx.strokePath()
            }

            // Body
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx - w * 0.15, y: cy + w * 0.18))
            ctx.addQuadCurve(
                to: CGPoint(x: cx - w * 0.2, y: h * 0.85),
                control: CGPoint(x: cx - w * 0.25, y: h * 0.65)
            )
            ctx.addLine(to: CGPoint(x: cx + w * 0.2, y: h * 0.85))
            ctx.addQuadCurve(
                to: CGPoint(x: cx + w * 0.15, y: cy + w * 0.18),
                control: CGPoint(x: cx + w * 0.25, y: h * 0.65)
            )
            ctx.strokePath()

            // Tail
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx + w * 0.2, y: h * 0.8))
            ctx.addQuadCurve(
                to: CGPoint(x: cx + w * 0.35, y: h * 0.6),
                control: CGPoint(x: cx + w * 0.38, y: h * 0.8)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: cx + w * 0.3, y: h * 0.5),
                control: CGPoint(x: cx + w * 0.32, y: h * 0.52)
            )
            ctx.strokePath()

            // Ground
            ctx.beginPath()
            ctx.move(to: CGPoint(x: w * 0.15, y: h * 0.85))
            ctx.addLine(to: CGPoint(x: w * 0.85, y: h * 0.85))
            ctx.strokePath()
        }
    }

    // MARK: - Arc-en-ciel

    private static func renderRainbow(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height
            let cx = w * 0.5
            let cy = h * 0.7

            let colors: [UIColor] = [.red, .orange, .yellow, .green, .blue, .purple]
            for (i, color) in colors.enumerated() {
                ctx.setStrokeColor(color.cgColor)
                ctx.setLineWidth(w * 0.04)
                let radius = w * (0.3 - CGFloat(i) * 0.045)
                ctx.beginPath()
                ctx.addArc(center: CGPoint(x: cx, y: cy), radius: radius, startAngle: .pi, endAngle: 0, clockwise: true)
                ctx.strokePath()
            }

            ctx.setStrokeColor(UIColor.black.cgColor)
            ctx.setLineWidth(4)

            // Cloud left
            ctx.strokeEllipse(in: CGRect(x: w * 0.08, y: h * 0.62, width: w * 0.12, height: h * 0.08))
            ctx.strokeEllipse(in: CGRect(x: w * 0.14, y: h * 0.58, width: w * 0.1, height: h * 0.1))
            ctx.strokeEllipse(in: CGRect(x: w * 0.2, y: h * 0.64, width: w * 0.1, height: h * 0.06))

            // Cloud right
            ctx.strokeEllipse(in: CGRect(x: w * 0.8, y: h * 0.62, width: w * 0.12, height: h * 0.08))
            ctx.strokeEllipse(in: CGRect(x: w * 0.78, y: h * 0.58, width: w * 0.1, height: h * 0.1))
            ctx.strokeEllipse(in: CGRect(x: w * 0.72, y: h * 0.64, width: w * 0.1, height: h * 0.06))

            // Ground
            ctx.beginPath()
            ctx.move(to: CGPoint(x: 0, y: h * 0.75))
            ctx.addLine(to: CGPoint(x: w, y: h * 0.75))
            ctx.strokePath()
        }
    }

    // MARK: - Fusée

    private static func renderRocket(size: CGSize) -> UIImage {
        makeRenderer(size: size) { ctx, size in
            setupContext(ctx)
            let w = size.width
            let h = size.height
            let cx = w * 0.5

            // Body
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx, y: h * 0.08))
            ctx.addQuadCurve(
                to: CGPoint(x: cx + w * 0.1, y: h * 0.3),
                control: CGPoint(x: cx + w * 0.08, y: h * 0.15)
            )
            ctx.addLine(to: CGPoint(x: cx + w * 0.1, y: h * 0.6))
            ctx.addLine(to: CGPoint(x: cx - w * 0.1, y: h * 0.6))
            ctx.addLine(to: CGPoint(x: cx - w * 0.1, y: h * 0.3))
            ctx.addQuadCurve(
                to: CGPoint(x: cx, y: h * 0.08),
                control: CGPoint(x: cx - w * 0.08, y: h * 0.15)
            )
            ctx.closePath()
            ctx.strokePath()

            // Window
            ctx.strokeEllipse(in: CGRect(x: cx - w * 0.05, y: h * 0.25, width: w * 0.1, height: w * 0.1))

            // Left fin
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx - w * 0.1, y: h * 0.45))
            ctx.addLine(to: CGPoint(x: cx - w * 0.2, y: h * 0.65))
            ctx.addLine(to: CGPoint(x: cx - w * 0.1, y: h * 0.6))
            ctx.closePath()
            ctx.strokePath()

            // Right fin
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx + w * 0.1, y: h * 0.45))
            ctx.addLine(to: CGPoint(x: cx + w * 0.2, y: h * 0.65))
            ctx.addLine(to: CGPoint(x: cx + w * 0.1, y: h * 0.6))
            ctx.closePath()
            ctx.strokePath()

            // Flames
            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx - w * 0.06, y: h * 0.6))
            ctx.addQuadCurve(
                to: CGPoint(x: cx, y: h * 0.8),
                control: CGPoint(x: cx - w * 0.04, y: h * 0.72)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: cx + w * 0.06, y: h * 0.6),
                control: CGPoint(x: cx + w * 0.04, y: h * 0.72)
            )
            ctx.closePath()
            ctx.strokePath()

            ctx.beginPath()
            ctx.move(to: CGPoint(x: cx - w * 0.03, y: h * 0.6))
            ctx.addQuadCurve(
                to: CGPoint(x: cx, y: h * 0.72),
                control: CGPoint(x: cx - w * 0.02, y: h * 0.66)
            )
            ctx.addQuadCurve(
                to: CGPoint(x: cx + w * 0.03, y: h * 0.6),
                control: CGPoint(x: cx + w * 0.02, y: h * 0.66)
            )
            ctx.closePath()
            ctx.strokePath()

            // Stars around
            for (sx, sy, sr) in [(0.15, 0.15, 0.03), (0.82, 0.2, 0.025), (0.12, 0.5, 0.02), (0.85, 0.55, 0.03), (0.2, 0.8, 0.025), (0.78, 0.85, 0.02)] {
                drawSmallStar(ctx, cx: w * sx, cy: h * sy, radius: w * sr)
            }
        }
    }
}
