//
//  ChordWizardApp.swift
//  ChordWizard
//
//  Created by Artem on 06.06.2024.
//

import SwiftUI

@main
struct ChordWizardApp: App {
    var body: some Scene {
        WindowGroup {
          ChordPDFExportView(
              title: "My Chords",
              chords: [
                  ChordModel(name: "Fmaj7", chordArray: [1, 3, 3, 2, 5, 5]),
                  ChordModel(name: "Gmaj7", chordArray: [0, -1, -1, 7, 7, 3]),
                  ChordModel(name: "C", chordArray: [-1, 3, 2, 0, 1, 0]),
                  ChordModel(name: "Cmaj", chordArray: [8, -1, 9, 9, 8, -1]),
                  ChordModel(name: "Dmaj", chordArray: [-1, -1, 4, 6, 3, 5]),
                  ChordModel(name: "Bb13b5", chordArray: [6, -1, 6, 7, 8, 0]),
                  ChordModel(name: "Am11", chordArray: [-1, 7, 10, 7, 10, 7]),
                  ChordModel(name: "Dmaj", chordArray: [-1, -1, 0, 2, 2, 2]),
              ]
          )
        }
    }
}
