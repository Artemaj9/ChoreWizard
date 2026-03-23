import SwiftUI

struct ModernConnections: View {
  @StateObject var chordAnalyzer = ChordAnalyzer(
    initialChords: [ChordModel(name: "Cmaj7", chordArray: [-1, 3, 5, 4, 5, -1], chordType: .maj, extensionType: .seven)],
    secondChords: [ChordModel(name: "Am7", chordArray: [-1, 0, 2, 2, 1, 0], chordType: .min, extensionType: .seven)]
  )
  
  @StateObject var chordGenerator = ChordGenerator()
  @State var criteria = 3
  var body: some View {
    VStack {
      HStack {
        Button {
          if criteria > 0 {
            criteria -= 1
          } else {
            criteria = 0
          }
        } label: {
          Text("-")
            .font(.title)
        }
        
      //  .padding(.trailing)
    
        
        Text("\(criteria)")
        
        Button {
          if criteria < 12 {
            criteria += 1
          } else {
            criteria = 0
          }
        } label: {
          Text("+")
        }
        .padding(.trailing)
       
        
        Button {
          analyzeChords()
        } label: {
          Text("Analyze")
        }
        .buttonStyle(.borderedProminent)
      }
      ScrollView {
        LazyVStack(spacing: 0) {
          ForEach (chordAnalyzer.coolConections.indices, id: \.self) { index in
            HStack {
              ChordDiagramView(
                chordModel: chordAnalyzer.coolConections[index].0,
                size: CGSize(width: 150, height: 150),
                minDraw: 150
              )

              ChordDiagramView(
                chordModel: chordAnalyzer.coolConections[index].1,
                size: CGSize(width: 150, height: 150),
                minDraw: 150
              )
            }
//            .overlay(alignment: .center) {
//                              Text(" \(chordAnalyzer.coolConections[index].2)")
//                
//                .offset(x: 10, y: 16)
//                .font(.body)
//                .foregroundStyle(.green)
//                          //  }
//            }
            .padding(.vertical)
          }
          Color.clear.frame(height: 200)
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
      print("Stat1: \(chordAnalyzer.chordStats([-1, -1, 2, 4, 1, 3]))")
      print("Stat2: \(chordAnalyzer.chordStats([-1, 7, 9, 5, 8, -1]))")
      analyzeChords()
    }
//    .onAppear {
//      chordAnalyzer.analyzeArrays(chordAnalyzer.dm7, chordAnalyzer.g7, criteria: 4)
//      print("Cool connections count: \(chordAnalyzer.coolConections.count)")
//      
//    }
  }
  
  func analyzeChords() {
    chordAnalyzer.analyzeArrays(modernMaj, chordGenerator.generateCord(step: 10, initialChords: modernMaj, name: "Bbmaj9"), criteria: criteria)
  }
}

#Preview {
  ModernConnections()
}
