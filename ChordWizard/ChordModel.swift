import Foundation

struct ChordModel: Identifiable, Equatable, Hashable {
    let name: String?
    let chordArray: [Int]
    var chordType: ChordType? = .maj
    var extensionType: ExtensionType? = .seven
    var chordSystem: ChordSystem? = nil
    var source: String? = nil
    var id = UUID()
  
  static func == (lhs: Self, rhs: Self) -> Bool {
    lhs.name == rhs.name &&
    lhs.chordArray == rhs.chordArray &&
    lhs.chordType == rhs.chordType &&
    lhs.extensionType == rhs.extensionType
  }
}

enum ChordType {
  case min, maj, dom, domAlt, halfDim, dim, aug, domSus4
}

enum ExtensionType {
  case non, seven, nine, eleven, thirteen
}

enum ChordSystem {
    case mainSept,
         mainnon,
         drop2,
         drop3,
         drop4,
         drop24,
         drop34,
         drop23,
         drop234,
         doubleDrop2Drop3,
         doubleDrop2Drop4,
         doubleDrop2Drop3Drop4,
         doubleDrop2,
         r379,
         s5r9,
         r579,
         r273,
         r275,
         triad,
         drop2triad,
         drop3triad,
         openstring
}

// все аккорды без открытых струн свести к одному, например A.
