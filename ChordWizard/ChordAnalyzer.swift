import SwiftUI

/// <#Description#>
class ChordAnalyzer: ObservableObject {
  var fm7 = [ChordModel]()
  var bb7 = [ChordModel]()
  var ebmaj7 = [ChordModel]()
  var vmcm7 = [ChordModel]()
  var g7 = [ChordModel]()
  var dm7 = [ChordModel]()
  var firstChordContainer = [ChordModel]()
  var secondChordContainer = [ChordModel]()
 // var initialChords = [ChordModel]()
 // var secondChords = [ChordModel]()
  //var thirdChords = [ChordModel]()
  // var fourphChords = [ChordModel]()
  @Published var coolConections: [(ChordModel,ChordModel, Int)] = []
  @Published var coolConections3: [(ChordModel,ChordModel,ChordModel, Int)] = []
  @Published var coolConections4: [(ChordModel,ChordModel,ChordModel,ChordModel, Int)] = []
  
  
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
    print("Count: \(coolConections.count)")
  }
  
  func analyzeArrays(_ initialChords: [ChordModel], _ secondChords: [ChordModel], _ thirdChords: [ChordModel], _ isCenterSound: Bool = false, criteria: Int) {
    
    var resultConections: [(ChordModel, ChordModel, ChordModel, Int)] = []
    var count = 0
    
    for i in 0...initialChords.count - 1 {
      for j in 0...secondChords.count - 1 {
        for k in 0...thirdChords.count - 1 {
          if (abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0) <= criteria  && abs(chordStats(secondChords[j].chordArray).0 - chordStats(thirdChords[k].chordArray).0) <= criteria)
          /*    || abs(chordStats(initialChords[i].chordArray).1 - chordStats(secondChords[j].chordArray).1) <= 0.5*/
          {
            resultConections.append((initialChords[i], secondChords[j], thirdChords[k], max(abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0), abs(chordStats(secondChords[j].chordArray).0 - chordStats(thirdChords[k].chordArray).0))))
            count += 1
          }
        }
      }
    }
    coolConections3 = resultConections
  }
  
  
  func analyzeArrays(_ initialChords: [ChordModel], _ secondChords: [ChordModel], _ thirdChords: [ChordModel], _ fourthChords: [ChordModel], _ isCenterSound: Bool = false, criteria1: Int = 1000, criteria2: Int = 1000, criteria3: Int = 1000, averageCriteria: Int = 1000, maxCriteria: Int = 1000) {
    
    var resultConections: [(ChordModel, ChordModel, ChordModel, ChordModel, Int)] = []
    var count = 0
    
    for i in 0...initialChords.count - 1 {
      for j in 0...secondChords.count - 1 {
        for k in 0...thirdChords.count - 1 {
          for l in 0...fourthChords.count - 1 {
            if  abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0) <= criteria1
                && 
                abs(chordStats(secondChords[j].chordArray).0 - chordStats(thirdChords[k].chordArray).0) <= criteria2
                  &&
                abs(chordStats(thirdChords[k].chordArray).0 - chordStats(fourthChords[l].chordArray).0) <= criteria3
                  &&
                  (abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0) + abs(chordStats(secondChords[j].chordArray).0 - chordStats(thirdChords[k].chordArray).0) +     abs(chordStats(thirdChords[k].chordArray).0 - chordStats(fourthChords[l].chordArray).0)) <= averageCriteria * 3
                  &&
                  max(abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0),abs(chordStats(secondChords[j].chordArray).0 - chordStats(thirdChords[k].chordArray).0),    abs(chordStats(thirdChords[k].chordArray).0 - chordStats(fourthChords[l].chordArray).0)) <= maxCriteria
            {
              resultConections.append((initialChords[i], secondChords[j], thirdChords[k],fourthChords[l], max(abs(chordStats(initialChords[i].chordArray).0 - chordStats(secondChords[j].chordArray).0), abs(chordStats(secondChords[j].chordArray).0 - chordStats(thirdChords[k].chordArray).0), (abs(chordStats(thirdChords[k].chordArray).0 - chordStats(fourthChords[l].chordArray).0)))))
              count += 1
            }
          }
        }
      }
    }
    coolConections4 = resultConections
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
          if index == 4 {
            // струна 2 это 19
            // струна 1 это 24
            summ += 19 + note
          } else if index == 5 {
            summ += 24 + note
          }
        }
      }
    }
    //print(quantity)
    soundCenter = Double(summ) / Double(quantity)
    // print("Soundcenter: \(soundCenter)")
    return (summ,soundCenter)
  }
  
  func chordFilter(_ chords: [ChordModel], minFret: Int, maxFret: Int) -> [ChordModel] {
    var filteredChords = [ChordModel]()
    
    for chord in chords {
      for i in (0..<6) {
          if chord.chordArray[i] != -1 && (chord.chordArray[i] > maxFret || chord.chordArray[i] < minFret) {
            break
          }
        if i == 5 {
          filteredChords.append(chord)
        }
      }
    }
    return filteredChords
    }
    
  
  
  init(initialChords: [ChordModel], secondChords: [ChordModel]) {
    self.ebmaj7 = chordFilter(ChordGenerator.shared.generateCord(step: 3, initialChords: cmaj7, name: "Ebmaj7"), minFret: 6, maxFret: 10)
    self.fm7 =  chordFilter(ChordGenerator.shared.generateCord(step: 5, initialChords: cm7, name: "Fm7"), minFret: 6, maxFret: 10)
    self.bb7 =  chordFilter(ChordGenerator.shared.generateCord(step: 10, initialChords: c7, name: "Bb7"), minFret: 6, maxFret: 10)
    self.g7 =  ChordGenerator.shared.generateCord(step: 7, initialChords: c7, name: "G7")
    self.vmcm7 =  chordFilter(cm7, minFret: 2, maxFret: 10)
    self.dm7 =  chordFilter(ChordGenerator.shared.generateCord(step: 2, initialChords: cm7, name: "Dm7"), minFret: 6, maxFret: 10)
    print("fm7 count \(fm7.count)")
    print("bb7 count \(bb7.count)")
    print("Ebmaj7 count \(ebmaj7.count)")
    print("vmcm Count \(vmcm7.count)")
//    self.initialChords = cmaj7
//    self.secondChords = [ChordModel(name: "G7", chordArray: [-1, 10, -1, 10, 12, 12], chordType: .dom, extensionType: .seven)]
  }
}

//0: 0 - 1
//1: 0 - 5
//2: 0 - 10
//3: 0 15
//4: 0 19
//5: 0 24
