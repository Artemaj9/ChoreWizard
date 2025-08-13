//
//  ContentView.swift
//  ChordWizard
//
//  Created by Artem on 06.06.2024.
//

import SwiftUI

struct ContentView: View {
  //  @StateObject var chordAnalyzer = ChordAnalyzer()
    var body: some View {
      VStack {
        
       // Conections()
          chord
//
//        chord
//        let renderer = ImageRenderer(content: chord)
//            if let uiImage = renderer.uiImage {
//                let image = Image(uiImage: uiImage)
//                ShareLink(item: image, preview: SharePreview("Heart", image: image))
//            }
      }
        .padding()
        .onAppear {
           // print("\(chordAnalyzer.chordSumm([-1,7,10,7,10,7]))"    )
        }
      

      }
  var chord: some View {
    ChordDiagramView(chordModel : ChordModel(name: "Fmaj7", chordArray: [1,3,3,2,5,5], chordType: .maj, extensionType: .seven))
    }
}

#Preview {
    ContentView()
}
