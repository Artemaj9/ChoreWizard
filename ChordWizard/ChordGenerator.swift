//
//  ChordGenerator.swift
//

import SwiftUI

class ChordGenerator: ObservableObject {
  static let shared = ChordGenerator()
  
  func generateCord(step: Int, initialChords: [ChordModel], name: String) -> [ChordModel] {
    var outputChords = [ChordModel]()
    for i in (0..<initialChords.count) {
      var secondFlag = true
      var newChordArray = Array(repeating: -1, count: 6)
      for j in 0..<6 {
        if initialChords[i].chordArray[j] != -1 {
          newChordArray[j] = initialChords[i].chordArray[j] + step
          if secondFlag && newChordArray[j] < 12 {
            secondFlag = false
          }
        }
      }
      
      outputChords.append(ChordModel(name: name, chordArray: newChordArray, chordType: initialChords[i].chordType, extensionType: initialChords[i].extensionType))
     
      if secondFlag {
        for k in 0..<6 {
          if newChordArray[k] != -1 {
            newChordArray[k] -= 12
          }
        }
        outputChords.append(ChordModel(name: name, chordArray: newChordArray, chordType: initialChords[i].chordType, extensionType: initialChords[i].extensionType))
      }
      
      secondFlag = true
    }
    return outputChords
  }
}
