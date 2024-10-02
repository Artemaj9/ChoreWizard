import SwiftUI
// если расстояние между минимальным и максимальным 4 лада или меньше,
// то в центре рисовать
struct ChordDiagramView: View {
    let chordModel: ChordModel /*ChordModel(name: "Cmaj9", chordArray: [-1,8,2,4,3,-1])*/
    //var chordArray: [Int] = [0, 5, 4, 0, 3, -1]
    @State var drawArray: [Int] = []
    @State var size: CGSize = .zero
    @State var minFret = 0
    @State var maxFret = 0
    @State var chordTextField: String?
    @State var multiplyer = 1
    @State var minDraw: CGFloat = 1
    var body: some View {
        VStack {
            Text(chordModel.name ?? "")
                .font(.title2)
            FretBoardShape()
                .stroke()
                .frame(width: 300, height: 170)
                .background {
                    GeometryReader { geo in
                        Color.clear
                            .onAppear {
                                size = geo.size
                            }
                    }
                }
                .overlay(alignment: .bottomLeading) {
                    ForEach(chordModel.chordArray.indices, id: \.self) { string in
                        Circle()
                            .frame(width: 16)
                            .offset(x: -8, y: 8)
                            .offset(
                                x: CGFloat(chordModel.chordArray[string] > 0 ?  chordModel.chordArray.map { $0 - minFret + 1 * multiplyer } [string]
                                           :
                                            chordModel.chordArray[string]) * size.width/6 - size.width/12,
                                y: -CGFloat(string) * size.height/5
                            )
                            .opacity(chordModel.chordArray[string] < 1 ? 0 : 1)
                    }
                }
                .overlay (alignment: .bottomLeading) {
//                    Text("\(max( chordModel.chordArray.filter { $0 > 0 }.min() ?? 0, 1) - multiplyer + 1)")
//                        .font(.title2)
//                        .offset(x: size.width/12 - 4, y: size.height/5)
      
                    Text("\(minFret)")
                        .font(.title2)
                        .offset(x: size.width/12 - 12 + (minDraw - 1) * size.width/6, y: size.height/5 + 2)
                    
                    Text("\(max( chordModel.chordArray.filter { $0 > 0 }.min() ?? 0, 1) + 4 -  multiplyer + 1) ")
                        .font(.title2)
                        .offset(x: size.width/12 - 4 + size.width/6 * 4 , y: size.height/5)
                    
                }
                .overlay (alignment: .bottomLeading) {
                    ForEach( chordModel.chordArray.indices, id: \.self) { string in
                        ZStack {
                            Circle()
                                .stroke()
                                .frame(width: radius * 2)
                                .offset(x: -8, y: 8)
                                .offset(
                                    x: -size.width/16,
                                    y: -CGFloat(string) * size.height/5
                                )
                                .opacity( chordModel.chordArray[string] == 0 ? 1 : 0)
                            Image(systemName: "multiply")
                                .frame(width: radius * 2)
                                .offset(x: -8, y: 8)
                                .offset(
                                    x: -size.width/16,
                                    y: -CGFloat(string) * size.height/5
                                )
                                .opacity( chordModel.chordArray[string] == -1 ? 1 : 0)
                        }
                    }
                }
        }
        .padding(70)
        .onAppear {
            minFret =  chordModel.chordArray.filter { $0 > 0 }.min()!
            maxFret =  chordModel.chordArray.filter { $0 > 0 }.max()!
            if maxFret - minFret <  4 && minFret > 1 {
                multiplyer = 2
            } else {
                multiplyer = 1
            }
            minDraw = CGFloat(
                chordModel.chordArray
                    .filter{ $0 > 0 }
                    .map { $0 - minFret + 1 * multiplyer }
                    .min() ?? 0)
            //print(minDraw)
        }
    }
}

extension Array {
}
private let radius: CGFloat = 8
#Preview {
        ScrollView {
//            VStack {
//                
//                ChordDiagramView(chordModel : ChordModel(name: "Fmaj7", chordArray: [1,3,3,2,5,5]))
//                ChordDiagramView(chordModel : ChordModel(name: "Gmaj7", chordArray: [0,-1,-1,7,7,3]))
//                ChordDiagramView(chordModel : ChordModel(name: "C", chordArray: [-1,3,2,0,1,0]))
//                ChordDiagramView(chordModel : ChordModel(name: "Cmaj", chordArray: [8,-1,9,9,8,-1]))
//                ChordDiagramView(chordModel: ChordModel(name: "Dmaj", chordArray: [-1,-1,4,6,3,5]))
//                ChordDiagramView(chordModel: ChordModel(name: "Bb13b5", chordArray: [6,-1,6,7,8,0]))
//                ChordDiagramView(chordModel: ChordModel(name: "Am11", chordArray: [-1,7,10,7,10,7]))
//                ChordDiagramView(chordModel: ChordModel(name: "Dmaj", chordArray: [-1,-1,0,2,2,2]))
//            }
        }
    }
