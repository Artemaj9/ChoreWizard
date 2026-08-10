//
//  ChordPDFGenerator.swift
//  ChordWizard
//
//  Turns a `[ChordModel]` into a multi-page PDF, laid out a fixed number of
//  chords per row (6 by default), with a document title at the top. Diagrams
//  are drawn by `ChordDiagramRenderer` (Core Graphics).
//
//  Usage:
//      let data = ChordPDFGenerator.makePDFData(title: "My Chords", chords: chords)
//      // or write straight to a file (defaults to a temp .pdf named after the title):
//      let url = try ChordPDFGenerator.writePDF(title: "My Chords", chords: chords)
//

import UIKit
import CoreGraphics
import OSLog

enum ChordPDFGenerator {

    /// Logs go to the unified logging system. View them in Xcode's console or in
    /// Console.app by filtering on subsystem "ChordWizard" / category "PDFExport".
    static let log = Logger(subsystem: "ChordWizard", category: "PDFExport")

    /// Page-level layout options.
    struct PageStyle {
        /// Page size in points. Default is US Letter (612 × 792).
        var pageSize = CGSize(width: 612, height: 792)
        var margin: CGFloat = 36
        /// How many chord diagrams to place per row.
        var chordsPerRow = 6
        /// Vertical gap between rows, as a fraction of a cell's width.
        var rowSpacingFactor: CGFloat = 0.12

        var titleFont = UIFont.boldSystemFont(ofSize: 24)
        var titleColor: UIColor = .black
        /// Gap under the document title before the first row of chords.
        var titleSpacing: CGFloat = 16

        /// Styling for the individual diagrams.
        var diagramStyle = ChordDiagramStyle()
    }

    /// Renders `chords` into a PDF document and returns its raw `Data`.
    /// Diagrams flow left-to-right, `style.chordsPerRow` per row, wrapping onto
    /// new pages as needed. `title` is drawn once at the top of the first page.
    static func makePDFData(title: String,
                            chords: [ChordModel],
                            style: PageStyle = PageStyle()) -> Data {
        let renderer = ChordDiagramRenderer(style: style.diagramStyle)
        let pageRect = CGRect(origin: .zero, size: style.pageSize)
        let pdf = UIGraphicsPDFRenderer(bounds: pageRect)

        let cols = max(1, style.chordsPerRow)
        let contentWidth = style.pageSize.width - style.margin * 2
        let cellWidth = contentWidth / CGFloat(cols)
        let cellHeight = renderer.naturalCellHeight(forWidth: cellWidth)
        let rowSpacing = cellWidth * style.rowSpacingFactor
        let bottomLimit = style.pageSize.height - style.margin

        log.debug("Rendering PDF '\(title, privacy: .public)' — \(chords.count) chord(s), \(cols) per row, cell \(cellWidth, format: .fixed(precision: 1))×\(cellHeight, format: .fixed(precision: 1))")

        return pdf.pdfData { gctx in
            let ctx = gctx.cgContext
            var isFirstPage = true

            // Starts a fresh page and returns the y-offset of the first row.
            func beginPage() -> CGFloat {
                gctx.beginPage()
                var top = style.margin
                if isFirstPage {
                    let attributes: [NSAttributedString.Key: Any] = [
                        .font: style.titleFont,
                        .foregroundColor: style.titleColor
                    ]
                    let attributed = NSAttributedString(string: title, attributes: attributes)
                    let size = attributed.size()
                    attributed.draw(at: CGPoint(x: (style.pageSize.width - size.width) / 2, y: top))
                    top += size.height + style.titleSpacing
                    isFirstPage = false
                }
                return top
            }

            var y = beginPage()
            var col = 0
            for chord in chords {
                if col == cols {                       // wrap to the next row
                    col = 0
                    y += cellHeight + rowSpacing
                }
                if y + cellHeight > bottomLimit {      // start a new page when the row won't fit
                    y = beginPage()
                    col = 0
                }
                let x = style.margin + CGFloat(col) * cellWidth
                renderer.draw(chord,
                              in: CGRect(x: x, y: y, width: cellWidth, height: cellHeight),
                              context: ctx)
                col += 1
            }
        }
    }

    /// Writes the PDF to `url` and returns it. When `url` is `nil` the file is
    /// written to the app's Documents directory (persistent and visible in the
    /// Files app under "On My iPhone › ChordWizard"), named after the title.
    /// Logs the resolved path and byte count, or the error on failure.
    @discardableResult
    static func writePDF(title: String,
                         chords: [ChordModel],
                         to url: URL? = nil,
                         style: PageStyle = PageStyle()) throws -> URL {
        let data = makePDFData(title: title, chords: chords, style: style)
        let destination = url ?? defaultURL(for: title)
        do {
            try data.write(to: destination, options: .atomic)
            log.info("Saved PDF (\(data.count) bytes) to: \(destination.path, privacy: .public)")
            return destination
        } catch {
            log.error("Failed to write PDF to \(destination.path, privacy: .public): \(error.localizedDescription, privacy: .public)")
            throw error
        }
    }

    /// Default save location: the app's Documents directory.
    static func defaultURL(for title: String) -> URL {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documents
            .appendingPathComponent(sanitizedFileName(title))
            .appendingPathExtension("pdf")
    }

    /// Strips characters that aren't valid in a file name.
    private static func sanitizedFileName(_ title: String) -> String {
        let invalid = CharacterSet(charactersIn: "/\\:?%*|\"<>")
        let cleaned = title.components(separatedBy: invalid).joined(separator: "-")
        let trimmed = cleaned.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "Chords" : trimmed
    }
}
