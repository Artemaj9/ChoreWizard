//
//  ChordDiagramRenderer.swift
//  ChordWizard
//
//  Core Graphics re-implementation of `ChordDiagramView` / `FretBoardShape`.
//  It draws the exact same diagram the SwiftUI views produce — fretboard grid,
//  finger dots, ×/○ markers and the two fret-number labels — but straight into
//  a CGContext so it can be rasterised off-screen (PDF export, UIImage, …).
//
//  The on-screen views are left untouched; this is an additive, standalone path.
//

import UIKit
import CoreGraphics

/// Visual configuration for one chord diagram. Distances are kept as fractions
/// of the cell width so a diagram scales cleanly at any size.
struct ChordDiagramStyle {
    /// Title font size as a fraction of the cell width.
    var titleFontFraction: CGFloat = 0.17
    /// Fret-number font size as a fraction of the cell width.
    var labelFontFraction: CGFloat = 0.13
    /// Left gutter (holding the ×/○ markers) as a fraction of the cell width.
    var markerGutterFraction: CGFloat = 0.18
    /// Finger-dot radius as a fraction of the smaller grid cell dimension.
    var dotRadiusFactor: CGFloat = 0.32
    /// ×/○ marker radius as a fraction of the string spacing.
    var markerRadiusFactor: CGFloat = 0.30
    /// Grid height / grid width — matches the on-screen 160×100 board.
    var gridAspect: CGFloat = 100.0 / 160.0

    var lineWidth: CGFloat = 1.2
    var strokeColor: UIColor = .black
    var dotColor: UIColor = .black
    var textColor: UIColor = .black

    /// Fixed geometry of a guitar fretboard window: 6 strings, 6 fret spaces.
    let stringCount = 6
    let fretSpaces = 6
}

/// Renders `ChordModel`s with Core Graphics. Stateless — one instance can draw
/// any number of diagrams into any context.
struct ChordDiagramRenderer {
    var style = ChordDiagramStyle()

    // MARK: - Layout helpers

    private func titleAreaHeight(_ w: CGFloat) -> CGFloat { w * style.titleFontFraction * 1.6 }
    private func labelAreaHeight(_ w: CGFloat) -> CGFloat { w * style.labelFontFraction * 1.8 }
    private func gutter(_ w: CGFloat) -> CGFloat { w * style.markerGutterFraction }

    /// The natural height a diagram occupies for a given cell width, keeping the
    /// fretboard at the same proportions as the on-screen view. Callers use this
    /// to size grid cells before laying diagrams out.
    func naturalCellHeight(forWidth w: CGFloat) -> CGFloat {
        let gridW = w - gutter(w)
        let gridH = gridW * style.gridAspect
        return titleAreaHeight(w) + gridH + labelAreaHeight(w)
    }

    // MARK: - Drawing

    /// Draws one chord diagram so it fills `rect` (in the context's coordinate
    /// space, top-left origin as set up by UIKit's PDF/image renderers).
    func draw(_ chord: ChordModel, in rect: CGRect, context ctx: CGContext) {
        let w = rect.width
        let titleH = titleAreaHeight(w)
        let labelH = labelAreaHeight(w)
        let gut = gutter(w)

        let gridRect = CGRect(
            x: rect.minX + gut,
            y: rect.minY + titleH,
            width: rect.width - gut,
            height: rect.height - titleH - labelH
        )
        guard gridRect.width > 0, gridRect.height > 0 else { return }

        let cellW = gridRect.width / CGFloat(style.fretSpaces)        // 6 fret spaces
        let cellH = gridRect.height / CGFloat(style.stringCount - 1)  // 5 gaps -> 6 strings

        // String index 0 is the bottom line, index 5 the top — same as ChordDiagramView.
        func stringY(_ s: Int) -> CGFloat {
            gridRect.minY + CGFloat((style.stringCount - 1) - s) * cellH
        }

        // MARK: Title
        if let name = chord.name, !name.isEmpty {
            let font = UIFont.systemFont(ofSize: w * style.titleFontFraction)
            drawText(name,
                     centeredAt: CGPoint(x: rect.midX, y: rect.minY + titleH / 2),
                     font: font, color: style.textColor)
        }

        // MARK: Fretboard grid (Core Graphics rewrite of FretBoardShape, same logic)
        ctx.saveGState()
        ctx.setStrokeColor(style.strokeColor.cgColor)
        ctx.setLineWidth(style.lineWidth)
        ctx.setLineJoin(.miter)
        for i in 0...style.fretSpaces {                     // vertical fret lines
            let x = gridRect.minX + CGFloat(i) * cellW
            ctx.move(to: CGPoint(x: x, y: gridRect.minY))
            ctx.addLine(to: CGPoint(x: x, y: gridRect.maxY))
        }
        for j in 0..<style.stringCount {                    // horizontal string lines
            let y = gridRect.minY + CGFloat(j) * cellH
            ctx.move(to: CGPoint(x: gridRect.minX, y: y))
            ctx.addLine(to: CGPoint(x: gridRect.maxX, y: y))
        }
        ctx.strokePath()
        ctx.restoreGState()

        let array = chord.chordArray
        let played = array.filter { $0 > 0 }

        if let minFret = played.min(), let maxFret = played.max() {
            // Fret-window logic, identical to ChordDiagramView's .onAppear.
            let multiplyer = (maxFret - minFret < 4 && minFret > 1) ? 2 : 1

            // Finger dots: centered in their fret space, sitting on the string line.
            let dotR = min(cellW, cellH) * style.dotRadiusFactor
            ctx.setFillColor(style.dotColor.cgColor)
            for (s, fret) in array.enumerated() where fret > 0 {
                let column = fret - minFret + multiplyer     // 1-based fret space
                let cx = gridRect.minX + (CGFloat(column) - 0.5) * cellW
                let cy = stringY(s)
                ctx.fillEllipse(in: CGRect(x: cx - dotR, y: cy - dotR,
                                           width: dotR * 2, height: dotR * 2))
            }

            // Fret-number labels — same values & positions as ChordDiagramView.
            let labelFont = UIFont.systemFont(ofSize: w * style.labelFontFraction)
            let labelY = gridRect.maxY + labelH / 2
            let leftX = gridRect.minX + (CGFloat(multiplyer) - 0.5) * cellW
            let rightX = gridRect.minX + 4.5 * cellW
            drawText("\(minFret)",
                     centeredAt: CGPoint(x: leftX, y: labelY),
                     font: labelFont, color: style.textColor)
            drawText("\(minFret + 5 - multiplyer)",
                     centeredAt: CGPoint(x: rightX, y: labelY),
                     font: labelFont, color: style.textColor)
        }

        // MARK: Muted (×) and open (○) markers, in the gutter left of the nut
        let markerR = cellH * style.markerRadiusFactor
        let markerX = rect.minX + gut / 2
        for (s, fret) in array.enumerated() {
            let center = CGPoint(x: markerX, y: stringY(s))
            switch fret {
            case 0:  drawOpenCircle(at: center, radius: markerR, context: ctx)
            case -1: drawCross(at: center, radius: markerR, context: ctx)
            default: break
            }
        }
    }

    // MARK: - Convenience

    /// Rasterises a single diagram to a `UIImage` (handy for SwiftUI previews).
    func image(for chord: ChordModel, width: CGFloat = 200, scale: CGFloat = 0) -> UIImage {
        let height = naturalCellHeight(forWidth: width)
        let format = UIGraphicsImageRendererFormat.default()
        if scale > 0 { format.scale = scale }
        let renderer = UIGraphicsImageRenderer(
            size: CGSize(width: width, height: height), format: format)
        return renderer.image { gctx in
            draw(chord,
                 in: CGRect(origin: .zero, size: CGSize(width: width, height: height)),
                 context: gctx.cgContext)
        }
    }

    // MARK: - Primitives

    private func drawText(_ string: String, centeredAt center: CGPoint,
                          font: UIFont, color: UIColor) {
        let attributes: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: color]
        let attributed = NSAttributedString(string: string, attributes: attributes)
        let size = attributed.size()
        attributed.draw(at: CGPoint(x: center.x - size.width / 2,
                                    y: center.y - size.height / 2))
    }

    private func drawOpenCircle(at c: CGPoint, radius r: CGFloat, context ctx: CGContext) {
        ctx.saveGState()
        ctx.setStrokeColor(style.strokeColor.cgColor)
        ctx.setLineWidth(style.lineWidth)
        ctx.strokeEllipse(in: CGRect(x: c.x - r, y: c.y - r, width: r * 2, height: r * 2))
        ctx.restoreGState()
    }

    private func drawCross(at c: CGPoint, radius r: CGFloat, context ctx: CGContext) {
        ctx.saveGState()
        ctx.setStrokeColor(style.strokeColor.cgColor)
        ctx.setLineWidth(style.lineWidth)
        ctx.setLineCap(.round)
        ctx.move(to: CGPoint(x: c.x - r, y: c.y - r))
        ctx.addLine(to: CGPoint(x: c.x + r, y: c.y + r))
        ctx.move(to: CGPoint(x: c.x - r, y: c.y + r))
        ctx.addLine(to: CGPoint(x: c.x + r, y: c.y - r))
        ctx.strokePath()
        ctx.restoreGState()
    }
}
