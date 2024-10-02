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
          ChordDiagramView(chordModel: ChordModel(name: "Dmaj", chordArray: [-1,-1,0,2,2,2], chordType: .maj, extensionType: .seven))
        }
    }
}
