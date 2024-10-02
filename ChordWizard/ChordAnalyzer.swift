import SwiftUI

/// <#Description#>
class ChordAnalyzer: ObservableObject {
    var initialChords = [ChordModel]()
    var secondChords = [ChordModel]()
    @Published var coolConections: [(ChordModel,ChordModel, Int)] = []
    
    func analyzeArrays(_ initialChords: [ChordModel], _ secondChords: [ChordModel], _ isCenterSound: Bool = false, criteria: Int) {
        
        var resultConections: [(ChordModel, ChordModel, Int)] = []
        var count = 0
        
        for i in 0...initialChords.count - 1 {
            for j in 0...secondChords.count - 1 {
                if abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0) <= criteria
                /*    || abs(chordStats(initialChords[i].chordArray).1 - chordStats(secondChords[j].chordArray).1) <= 0.5*/
                {
                    resultConections.append((initialChords[i], secondChords[j], abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0)))
                    count += 1
                }
            }
        }
        coolConections = resultConections
    }
    
    func chordStats(_ chord: [Int]) -> (Int, Double) {
        var summ = 0
        var soundCenter: Double = 0
        var quantity = 0
        for (index,note) in chord.enumerated() {
            if note != -1 {
                quantity += 1
                if index <= 3 {
                    summ += index * 5 + note
                } else {
                    summ += (index - 3) * 4 + 3 * 5 + note
                }
            }
        }
        print(quantity)
        soundCenter = Double(summ) / Double(quantity)
        print("Soundcenter: \(soundCenter)")
        return (summ,soundCenter)
    }
    

    init(initialChords: [ChordModel], secondChords: [ChordModel]) {
        self.initialChords = cmaj7
      self.secondChords = [ChordModel(name: "G7", chordArray: [-1, 10, -1, 10, 12, 12], chordType: .dom, extensionType: .seven)]
    }
}

//0: 0 - 1
//1: 0 - 5
//2: 0 - 10
//3: 0 15
//4: 0 19
//5: 0 24
