//
//  Connections4.swift
//  ChordWizard
//
//  Created by Artem on 02.10.2024.
//

import SwiftUI

struct Connections4: View {

      @StateObject var chordAnalyzer = ChordAnalyzer(
        initialChords: [ChordModel(name: "Cmaj7", chordArray: [-1, 3, 5, 4, 5, -1], chordType: .maj, extensionType: .seven)],
          secondChords: [ChordModel(name: "Am7", chordArray: [-1, 0, 2, 2, 1, 0], chordType: .min, extensionType: .seven)]
      )
    
    @StateObject var chordGenerator = ChordGenerator()
      var body: some View {
          ScrollView {
              LazyVStack(spacing: 0) {
                  ForEach (chordAnalyzer.coolConections4.indices, id: \.self) { index in
                      VStack {
                          ChordDiagramView(
                              chordModel: chordAnalyzer.coolConections4[index].0,
                              size: CGSize(width: 150, height: 150),
                              minDraw: 150
                          )
                          HStack {
                              Image(systemName: "arrowshape.forward")
                                  .resizable()
                                  .frame(width: 50, height: 30)
                                  .rotationEffect(.degrees(90))
                          }
                          ChordDiagramView(
                              chordModel: chordAnalyzer.coolConections4[index].1,
                              size: CGSize(width: 150, height: 150),
                              minDraw: 150
                          )
                        HStack {
                          Image(systemName: "arrowshape.forward")
                              .resizable()
                              .frame(width: 50, height: 30)
                              .rotationEffect(.degrees(90))
                        }
                        
                        ChordDiagramView(
                            chordModel: chordAnalyzer.coolConections4[index].2,
                            size: CGSize(width: 150, height: 150),
                            minDraw: 150
                        )
                        
                        HStack {
                          Image(systemName: "arrowshape.forward")
                            .resizable()
                            .frame(width: 50, height: 30)
                            .rotationEffect(.degrees(90))
                        }
                        
                        ChordDiagramView(
                            chordModel: chordAnalyzer.coolConections4[index].3,
                            size: CGSize(width: 150, height: 150),
                            minDraw: 150
                        )
                        
                        HStack {
                            Text("Connection: \(chordAnalyzer.coolConections4[index].4)")
                        }
                        
                      }
                  }
              }
  //            .background {
  //                Color.clear.onAppear(perform: {
  //                    for i in 0..<chordAnalyzer.coolConection chordAnalyzer.coolConections.count {
  //                        print(i)
  //                        print(ChordAnalyzer.coolConections)
  //                    }
  //                })
  //            }
              
          }
          .onAppear {
  //          chordAnalyzer.analyzeArrays(cmaj7, chordGenerator.generateCord(step: 9, initialChords: cm7, name: "am7"), criteria: 1)
            
            chordAnalyzer.analyzeArrays(chordAnalyzer.fm7, chordAnalyzer.bb7, chordAnalyzer.ebmaj7, chordAnalyzer.vmcm7,averageCriteria: 5)
            print("Cool connections count: \(chordAnalyzer.coolConections4.count)")
            
          }
            
            
  //            chordAnalyzer.analyzeArrays(chordAnalyzer.initialChords, chordAnalyzer.secondChords, criteria: 4)
  //
  ////            print("chordAnalyzer.coolConections.count connection 0: \(chordAnalyzer.coolConections.count)")
  //    print("chordAnalyzer.coolConections.count connection 0: \(chordAnalyzer.coolConections.count)")
  //            print("chordAnalyzer.coolConections.count: \(chordAnalyzer.coolConections)")
              }
        
              
          }

#Preview {
    Connections4()
}
