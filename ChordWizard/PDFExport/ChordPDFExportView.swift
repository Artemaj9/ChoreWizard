//
//  ChordPDFExportView.swift
//  ChordWizard
//
//  Optional, self-contained example of using `ChordPDFGenerator`. It shows a
//  6-per-row preview of the Core Graphics renderer and a ShareLink that exports
//  the same chords to a PDF. Not wired into the app's navigation — present it
//  yourself (e.g. as a sheet or a NavigationStack destination) to try it.
//

import SwiftUI

struct ChordPDFExportView: View {
    let title: String
    let chords: [ChordModel]

    private let renderer = ChordDiagramRenderer()
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 3)

    @State private var pdfURL: URL?
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 16) {
            Text(title)
                .font(.title2.bold())

            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(chords) { chord in
                        Image(uiImage: renderer.image(for: chord, width: 120, scale: 3))
                            .resizable()
                            .scaledToFit()
                    }
                }
                .padding()
            }

            if let pdfURL {
                ShareLink("Export PDF", item: pdfURL)
                    .buttonStyle(.borderedProminent)

                // Shows exactly where the file was saved, so you can find it
                // in the Files app (On My iPhone › ChordWizard) or copy the path.
                Text(pdfURL.path)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .textSelection(.enabled)
                    .multilineTextAlignment(.center)
            }

            if let errorMessage {
                Text("Save failed: \(errorMessage)")
                    .font(.callout)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
            }
        }
        .padding()
        .onAppear { exportPDF() }
    }

    private func exportPDF() {
        do {
            let url = try ChordPDFGenerator.writePDF(title: title, chords: chords)
            pdfURL = url
            errorMessage = nil
            ChordPDFGenerator.log.info("Export view PDF ready at: \(url.path, privacy: .public)")
            print("📄 ChordWizard PDF saved to: \(url.path)")
        } catch {
            pdfURL = nil
            errorMessage = error.localizedDescription
            ChordPDFGenerator.log.error("Export view failed: \(error.localizedDescription, privacy: .public)")
            print("❌ ChordWizard PDF save failed: \(error)")
        }
    }
}

#Preview {
    ChordPDFExportView(
        title: "My Chords",
        chords: [
            ChordModel(name: "Fmaj7", chordArray: [1, 3, 3, 2, 5, 5]),
            ChordModel(name: "Em9", chordArray: [0, -1, -1, 7, 7, 3]),
            ChordModel(name: "C", chordArray: [-1, 3, 2, 0, 1, 0]),
            ChordModel(name: "Cmaj", chordArray: [8, -1, 9, 9, 8, -1]),
            ChordModel(name: "Dmaj", chordArray: [-1, -1, 4, 6, 3, 5]),
            ChordModel(name: "Bb13b5", chordArray: [6, -1, 6, 7, 8, 0]),
            ChordModel(name: "Am11", chordArray: [-1, 7, 10, 7, 10, 7]),
            ChordModel(name: "Dmaj", chordArray: [-1, -1, 0, 2, 2, 2]),
          //  ChordModel(name: "Dmaj", chordArray: [5, -1, 9, 9, 9, 11])
            
        ]
    )
}
