//
//  Vocabulary.swift
//  ChordWizard
//
//  Created by Artem on 20.07.2024.
//

import Foundation

let cmaj7 = [
    
    // Main Sept (3)
  ChordModel(name: "Cmaj7", chordArray: [-1, -1, 10, 9, 8, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 3, 2, 0, 0, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [8, 7, 5, 4, -1, -1], chordType: .maj, extensionType: .seven),
    
    //Main Sept
  ChordModel(name: "Cmaj7", chordArray: [-1, 7, 5, 4, -1, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, 10, 9, -1, 13, -1], chordType: .maj, extensionType: .seven),

    // Drop 2 (12)
  ChordModel(name: "Cmaj7", chordArray: [-1, -1, 2, 4, 1, 3], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, -1, 5, 5, 5, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, -1, 9, 9, 8, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, -1, 10, 12, 12, 12], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, -1, 14, 16, 13, 15], chordType: .maj, extensionType: .seven),

  ChordModel(name: "Cmaj7", chordArray: [-1, 3, 5, 4, 5, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 7, 9, 5, 8, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 10, 10, 9, 12, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 14, 14, 12, 13, -1], chordType: .maj, extensionType: .seven),
    ChordModel(name: "Cmaj7", chordArray: [-1, 2, 2, 0, 1, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [3, 3, 2, 4, -1, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [7, 7, 5, 5, -1, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [8, 10, 9, 9, -1, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, 14, 10, 12, -1, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [15, 15, 14, 16, -1, -1], chordType: .maj, extensionType: .seven),
    
    // Drop 3 (8)
  ChordModel(name: "Cmaj7", chordArray: [-1, 3, -1, 4, 5, 3], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 7, -1, 5, 8, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 10, -1, 9, 12, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 14, -1, 12, 13, 12], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 15, -1, 16, 17, 15], chordType: .maj, extensionType: .seven),
    
  ChordModel(name: "Cmaj7", chordArray: [3, -1, 2, 4, 1, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [7, -1, 5, 5, 5, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [8, -1, 9, 9, 8, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, -1, 10, 12, 12, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [15, -1, 14, 16, 13, -1], chordType: .maj, extensionType: .seven),
  
  // Drop 3 double lead
  
//  ChordModel(name: "Cmaj7", chordArray: [-1, 3, 5, 4, 5, 3], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [-1, 7, 9, 5, 8, 7], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [-1, 10, 10, 9, 12, 8], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [-1, 14, 14, 12, 13, 12], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [-1, 15, 17, 16, 17, 15], chordType: .maj, extensionType: .seven),
//    
//  ChordModel(name: "Cmaj7", chordArray: [3, 3, 2, 4, 1, -1], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [7, 3, 5, 5, 5, -1], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [8, 10, 9, 9, 8, -1], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [12, 14, 10, 12, 12, -1], chordType: .maj, extensionType: .seven),
//  ChordModel(name: "Cmaj7", chordArray: [15, 15, 14, 16, 13, -1], chordType: .maj, extensionType: .seven),
    
    // Drop 24 (8)
  ChordModel(name: "Cmaj7", chordArray: [-1, 3, 5, -1, 5, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 7, 9, -1, 8, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 10, 10, -1, 12, 12], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 14, 14, -1, 13, 15], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 15, 17, -1, 17, 19], chordType: .maj, extensionType: .seven),
    
  ChordModel(name: "Cmaj7", chordArray: [3, 3, -1, 4, 5, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [7, 7, -1, 5, 8, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [8, 10, -1, 9, 12, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, 14, -1, 12, 13, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [15, 15, -1, 16, 17, -1], chordType: .maj, extensionType: .seven),
    
    // Drop 4 (4)
  ChordModel(name: "Cmaj7", chordArray: [8, -1, -1, 9, 8, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, -1, -1, 12, 12, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [7, -1, -1, 5, 5, 3], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [3, -1, -1, 4, 1, 0], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [15, -1, -1, 16, 13, 12], chordType: .maj, extensionType: .seven),
    
    // Drop 23 (8)
  ChordModel(name: "Cmaj7", chordArray: [-1, 3, 2, 4, -1, 3], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 7, 5, 5, -1, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 10, 9, 9, -1, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 14, 10, 12, -1, 12], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 15, 14, 16, -1, 15], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [8, 7, 9, -1, 8, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, 10, 10, -1, 12, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [15, 14, 14, -1, 13, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [7, 3, 5, -1, 5, -1], chordType: .maj, extensionType: .seven),
    
    // Drop 234 (2)
  ChordModel(name: "Cmaj7", chordArray: [8, 7, 5, -1, -1, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, 10, 9, -1, -1, 8], chordType: .maj, extensionType: .seven),
    
    // Drop 34 (4)
  ChordModel(name: "Cmaj7", chordArray: [8, 7, -1, -1, 8, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, 10, -1, -1, 12, 8], chordType: .maj, extensionType: .seven), // Starry voicing!
  ChordModel(name: "Cmaj7", chordArray: [7, 3, -1, -1, 5, 3], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [15, 14, -1, -1, 13, 12], chordType: .maj, extensionType: .seven),
    
    // Ultra Wide (4)
  ChordModel(name: "Cmaj7", chordArray: [3, 7, -1, 5, -1, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [7, 10, -1, 9, -1, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [8, -1, 9, 12, -1, 12], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [12, 14, -1, 12, 13, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [15, 19, -1, 17, -1, 19], chordType: .maj, extensionType: .seven),
    
    // 1 5 7 3 Drop 34 up2
  ChordModel(name: "Cmaj7", chordArray: [12, 14, -1, -1, 13, 15], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [3, 3, -1, -1, 5, 7], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [7, 7, -1, -1, 8, 8], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [8, 10, -1, -1, 12, 12], chordType: .maj, extensionType: .seven),
]


let cm7 = [
      // Main Sept (3)
    ChordModel(name: "Cm7", chordArray: [-1, -1, 10, 8, 8, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 15, 13, 12, 11, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, 6, 5, 3, -1, -1], chordType: .min, extensionType: .seven),
      
      //Main Sept
    ChordModel(name: "Cm7", chordArray: [-1, 6, 5, 3, -1, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, 10, 8, -1, 13, -1], chordType: .min, extensionType: .seven),

      // Drop 2 (12)
    ChordModel(name: "Cm7", chordArray: [-1, -1, 1, 3, 1, 3], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, -1, 5, 5, 4, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, -1, 8, 8, 8, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, -1, 10, 12, 11, 11], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, -1, 13, 15, 13, 15], chordType: .min, extensionType: .seven),

    ChordModel(name: "Cm7", chordArray: [-1, 3, 5, 3, 4, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 6, 8, 5, 8, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 10, 10, 8, 11, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 13, 13, 12, 13, -1], chordType: .min, extensionType: .seven),
      ChordModel(name: "Cm7", chordArray: [-1, 1, 1, 0, 1, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [3, 3, 1, 3, -1, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [6, 6, 5, 5, -1, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, 10, 8, 8, -1, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, 13, 10, 12, -1, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [15, 15, 13, 15, -1, -1], chordType: .min, extensionType: .seven),
      
      // Drop 3 (8)
    ChordModel(name: "Cm7", chordArray: [-1, 3, -1, 3, 4, 3], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 6, -1, 5, 8, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 10, -1, 8, 11, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 13, -1, 12, 13, 11], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 15, -1, 15, 16, 15], chordType: .min, extensionType: .seven),
      
    ChordModel(name: "Cm7", chordArray: [3, -1, 1, 3, 1, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [6, -1, 5, 5, 4, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, -1, 8, 8, 8, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, -1, 10, 12, 11, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [15, -1, 13, 15, 13, -1], chordType: .min, extensionType: .seven),
      
      // Drop 24 (8)
    ChordModel(name: "Cm7", chordArray: [-1, 3, 5, -1, 4, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 6, 8, -1, 8, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 10, 10, -1, 11, 11], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 13, 13, -1, 13, 15], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 15, 17, -1, 16, 18], chordType: .min, extensionType: .seven),
      
    ChordModel(name: "Cm7", chordArray: [3, 3, -1, 3, 4, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [6, 6, -1, 5, 8, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, 10, -1, 8, 11, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, 13, -1, 12, 13, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [15, 15, -1, 15, 16, -1], chordType: .min, extensionType: .seven),
      
      // Drop 4 (4)
    ChordModel(name: "Cm7", chordArray: [8, -1, -1, 8, 8, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11  , -1, -1, 12, 11, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [6, -1, -1, 5, 4, 3], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [15, -1, -1, 15, 13, 11], chordType: .min, extensionType: .seven),
    
      // Drop 23 (8)
    ChordModel(name: "Cm7", chordArray: [-1, 3, 1, 3, -1, 3], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 6, 5, 5, -1, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 10, 8, 8, -1, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 13, 10, 12, -1, 11], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [-1, 15, 13, 15, -1, 15], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, 6, 8, -1, 8, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, 10, 10, -1, 11, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [15, 13, 13, -1, 13, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [6, 3, 5, -1, 4, -1], chordType: .min, extensionType: .seven),
      
      // Drop 234 (2)
    ChordModel(name: "Cm7", chordArray: [8, 6, 5, -1, -1, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, 10, 8, -1, -1, 8], chordType: .min, extensionType: .seven),
      
      // Drop 34 (4)
    ChordModel(name: "Cm7", chordArray: [8, 6, -1, -1, 8, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, 10, -1, -1, 11, 8], chordType: .min, extensionType: .seven), // Starry voicing!
    ChordModel(name: "Cm7", chordArray: [6, 3, -1, -1, 4, 3], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [15, 13, -1, -1, 13, 11], chordType: .min, extensionType: .seven),
      
      // Ultra Wide (4)
    ChordModel(name: "Cm7", chordArray: [3, 6, -1, 5, -1, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [6, 10, -1, 8, -1, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, -1, 8, 12, 13, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [11, 13, -1, 12, 13, -1], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, -1, 8, 12, -1, 11], chordType: .min, extensionType: .seven),
      
      // 1 5 7 3 Drop 34 up
    ChordModel(name: "Cm7", chordArray: [11, 13, -1, -1, 13, 15], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [3, 3, -1, -1, 4, 6], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [6, 6, -1, -1, 8, 8], chordType: .min, extensionType: .seven),
    ChordModel(name: "Cm7", chordArray: [8, 10, -1, -1, 11, 11], chordType: .min, extensionType: .seven),
  ]
    
let c7 = [
    
    // Main Sept (3)
  ChordModel(name: "C7", chordArray: [-1, -1, 10, 9, 8, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 15, 14, 12, 11, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [8, 7, 5, 3, -1, -1], chordType: .dom, extensionType: .seven),
    
    //Main Sept
  ChordModel(name: "C7", chordArray: [-1, 7, 5, 3, -1, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, 10, 8, -1, 13, -1], chordType: .dom, extensionType: .seven),

    // Drop 2 (12)
  ChordModel(name: "C7", chordArray: [-1, -1, 2, 3, 1, 3], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, -1, 5, 5, 5, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, -1, 8, 9, 8, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, -1, 10, 12, 11, 12], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, -1, 14, 15, 13, 15], chordType: .dom, extensionType: .seven),

  ChordModel(name: "C7", chordArray: [-1, 3, 5, 3, 5, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 7, 8, 5, 8, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 10, 10, 9, 11, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 13, 14, 12, 13, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 1, 2, 0, 1, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [3, 3, 2, 3, -1, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [6, 7, 5, 5, -1, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [8, 10, 8, 9, -1, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, 13, 10, 12, -1, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [15, 15, 14, 15, -1, -1], chordType: .dom, extensionType: .seven),
    
    // Drop 3 (8)
  ChordModel(name: "C7", chordArray: [-1, 3, -1, 3, 5, 3], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 7, -1, 5, 8, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 10, -1, 9, 11, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 13, -1, 12, 13, 12], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 15, -1, 15, 17, 15], chordType: .dom, extensionType: .seven),
    
  ChordModel(name: "C7", chordArray: [3, -1, 2, 3, 1, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [6, -1, 5, 5, 5, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [8, -1, 8, 9, 8, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, -1, 10, 12, 11, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [15, -1, 14, 15, 13, -1], chordType: .dom, extensionType: .seven),
    
    // Drop 24 (8)
  ChordModel(name: "C7", chordArray: [-1, 3, 5, -1, 5, 5], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 7, 8, -1, 8, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 10, 10, -1, 11, 12], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 13, 14, -1, 13, 15], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 15, 17, -1, 17, 18], chordType: .dom, extensionType: .seven),
    
  ChordModel(name: "C7", chordArray: [3, 3, -1, 3, 5, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [6, 7, -1, 5, 8, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [8, 10, -1, 9, 11, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, 13, -1, 12, 13, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [15, 15, -1, 15, 17, -1], chordType: .dom, extensionType: .seven),
    
    // Drop 4 (4)
  ChordModel(name: "C7", chordArray: [8, -1, -1, 9, 8, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, -1, -1, 12, 11, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [6, -1, -1, 5, 5, 3], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [3, -1, -1, 3, 1, 0], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [15, -1, -1, 15, 13, 12], chordType: .dom, extensionType: .seven),
    
    // Drop 23 (8)
  ChordModel(name: "C7", chordArray: [-1, 3, 2, 3, -1, 3], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 7, 5, 5, -1, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 10, 8, 9, -1, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 13, 10, 12, -1, 12], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [-1, 15, 14, 15, -1, 15], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [8, 7, 8, -1, 8, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, 10, 10, -1, 11, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [15, 13, 14, -1, 13, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [6, 3, 5, -1, 5, -1], chordType: .dom, extensionType: .seven),
    
    // Drop 234 (2)
  ChordModel(name: "C7", chordArray: [8, 7, 5, -1, -1, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, 10, 8, -1, -1, 8], chordType: .dom, extensionType: .seven),
    
    // Drop 34 (4)
  ChordModel(name: "C7", chordArray: [8, 7, -1, -1, 8, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, 10, -1, -1, 11, 8], chordType: .dom, extensionType: .seven), // Starry voicing!
  ChordModel(name: "C7", chordArray: [6, 3, -1, -1, 5, 3], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [15, 13, -1, -1, 13, 12], chordType: .dom, extensionType: .seven),
    
    // Ultra Wide (4)
  ChordModel(name: "C7", chordArray: [3, 7, -1, 5, -1, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [6, 10, -1, 9, -1, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [8, -1, 8, 12, -1, 12], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [12, 13, -1, 12, 13, -1], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [15, 19, -1, 17, -1, 18], chordType: .dom, extensionType: .seven),
    
    // 1 5 7 3 Drop 34 up2
  ChordModel(name: "C7", chordArray: [12, 13, -1, -1, 13, 15], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [3, 3, -1, -1, 5, 6], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [6, 7, -1, -1, 8, 8], chordType: .dom, extensionType: .seven),
  ChordModel(name: "C7", chordArray: [8, 10, -1, -1, 11, 12], chordType: .dom, extensionType: .seven),
]

let cmaj9 = [
  // Drop 2 (12)
ChordModel(name: "Cmaj9", chordArray: [-1, -1, 2, 4, 3, 3], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj9", chordArray: [-1, -1, 5, 7, 5, 7], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [-1, -1, 9, 7, 8, 8], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj9", chordArray: [-1, -1, 10, 12, 12, 10], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [-1, -1, 14, 16, 13, 15], chordType: .maj, extensionType: .seven),

ChordModel(name: "Cmaj7", chordArray: [-1, 3, 2, 4, 3, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [-1, 7, 9, 7, 8, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [-1, 10, 10, 9, 12, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [-1, 14, 14, 12, 15, -1], chordType: .maj, extensionType: .seven),
  ChordModel(name: "Cmaj7", chordArray: [-1, 2, 2, 0, 3, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [3, 3, 2, 4, -1, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [7, 7, 5, 5, -1, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [8, 10, 9, 9, -1, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [12, 14, 10, 12, -1, -1], chordType: .maj, extensionType: .seven),
ChordModel(name: "Cmaj7", chordArray: [15, 15, 14, 16, -1, -1], chordType: .maj, extensionType: .seven),
  
]
  
//let am7 = [
//    // Drop 2 (12)
//    ChordModel(name: "Am7", chordArray: [-1, -1, 2, 2, 1, 3]),
//    ChordModel(name: "Am7", chordArray: [-1, -1, 5, 5, 5, 5]),
//    ChordModel(name: "Am7", chordArray: [-1, -1, 7, 9, 8, 8]),
//    ChordModel(name: "Am7", chordArray: [-1, -1, 10, 12, 12, 12]),
//    ChordModel(name: "Am7", chordArray: [-1, -1, 14, 14, 13, 15]),
//    
//    ChordModel(name: "Am7", chordArray: [-1, 0, 2, 0, 1, -1]),
//    ChordModel(name: "Am7", chordArray: [-1, 3, 5, 2, 5, -1]),
//    ChordModel(name: "Am7", chordArray: [-1, 7, 7, 5, 8, -1]),
//    ChordModel(name: "Am7", chordArray: [-1, 10, 10, 9, 10, -1]),
//    ChordModel(name: "Am7", chordArray: [-1, 13, 14, 14, 14, -1]),
//    
//    ChordModel(name: "Am7", chordArray: [-1, 0, 2, 0, 1, 3]),
//    ChordModel(name: "Am7", chordArray: [3, -1, 2, 2, 1, -1]),
//    ChordModel(name: "Am7", chordArray: [5, 7, 5, 5, -1, -1]),
//    ChordModel(name: "Am7", chordArray: [8, 10, 7, 9, -1, -1]),
//    ChordModel(name: "Am7", chordArray: [12, 15, -1, 13, 15])
//    
//    
//    ]

