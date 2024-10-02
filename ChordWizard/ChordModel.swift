import Foundation

struct ChordModel {
    let name: String?
    let chordArray: [Int]
    let chordType: ChordType
    let extensionType: ExtensionType
}

enum ChordType {
  case min, maj, dom, domAlt, halfDim, dim, aug, domSus4
}

enum ExtensionType {
  case non, seven, nine, eleven, thirteen
}
