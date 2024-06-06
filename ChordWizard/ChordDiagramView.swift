import SwiftUI
// если расстояние между минимальным и максимальным 4 лада или меньше,
// то в центре рисовать
struct ChordDiagramView: View {
    let chordModel = ChordModel(name: "Cmaj9", chordArray: [-1,3,2,4,3,-1])
    @State var chordArray: [Int] = [1,2,3,3,3,3]
    @State var size: CGSize = .zero
    @State var minFret = 0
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
                                print(size)
                            }
                    }
                }
                .overlay(alignment: .bottomLeading) {
                    ForEach(chordArray.indices, id: \.self) { string in
                        Circle()
                            .frame(width: 16)
                            .offset(x: -8, y: 8)
                            .offset(
                                x: CGFloat(chordArray[string] > 0 ? chordArray[string]  /*% (max(chordArray.filter { $0 > 0 }.min() ?? 0, 1) - 1)*/
                                           :
                                            chordArray[string]) * size.width/6 - size.width/12,
                                y: -CGFloat(string) * size.height/5
                            )
                            .opacity(chordArray[string] < 1 ? 0 : 1)
                    }
                }
                .overlay (alignment: .bottomLeading) {
                    Text("\(max(chordArray.filter { $0 > 0 }.min() ?? 0, 1))")
                        .font(.title2)
                        .offset(x: size.width/12 - 4, y: size.height/5)
                    Text("\(max(chordArray.filter { $0 > 0 }.min() ?? 0, 1) + 4)")
                        .font(.title2)
                        .offset(x: size.width/12 - 4 + size.width/6 * 4 , y: size.height/5)
                    
                }
                .overlay (alignment: .bottomLeading) {
                    ForEach(chordArray.indices, id: \.self) { string in
                        ZStack {
                            Circle()
                                .stroke()
                                .frame(width: radius * 2)
                                .offset(x: -8, y: 8)
                                .offset(
                                    x: -size.width/16,
                                    y: -CGFloat(string) * size.height/5
                                )
                                .opacity(chordArray[string] == 0 ? 1 : 0)
                            Image(systemName: "multiply")
                                .frame(width: radius * 2)
                                .offset(x: -8, y: 8)
                                .offset(
                                    x: -size.width/16,
                                    y: -CGFloat(string) * size.height/5
                                )
                                .opacity(chordArray[string] == -1 ? 1 : 0)
                        }
                    }
                }
        }
        .padding(70)
        .onAppear {
            minFret = chordArray.filter { $0 > 0}.min()!
          //  print("MinFret: \(minFret)")
        }
    }
//    private func minFretInArray (chordArray: [Int]) -> Int {
//        chordArray.filter {
//    }
}

extension Array {
}
private let radius: CGFloat = 8
#Preview {
    ChordDiagramView()
}
