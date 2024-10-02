//
//  TableOfChords.swift
//  ChordWizard
//
//  Created by Artem on 20.07.2024.
//

import SwiftUI

struct TableOfChords: View {
    
    let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 6, alignment: nil),
    ]
    var body: some View {
        LazyVGrid(
            columns: columns,
            alignment: .center,
            spacing: 6,
            pinnedViews: [.sectionHeaders],
            content: {
                Section(header:
                            Text("Section 1")
                            .foregroundColor(.white)
                            .font(.title)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.blue)
                            .padding()
                ) {
                    ForEach(0..<20) { index in
                      ChordDiagramView(chordModel: ChordModel(name: "Am11", chordArray: [-1,7,10,7,10,7], chordType: .min, extensionType: .eleven))
                           // .frame(height: 150)
                    }
                }
                
                Section(header:
                            Text("Section 2")
                            .foregroundColor(.white)
                            .font(.title)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.red)
                            .padding()
                ) {
                    ForEach(0..<20) { index in
                        Rectangle()
                            .fill(Color.green)
                            .frame(height: 150)
                    }
                }
                
        })
    }
}

#Preview {
    TableOfChords()
}
