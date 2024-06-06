import Foundation
import SwiftUI

struct FretBoardShape: Shape {
    
    func path(in rect: CGRect) -> Path {
        
        let gapBetweenStrings = (rect.maxY - rect.minY)/5
        let gapBetweenFrets =  (rect.maxX - rect.minX)/6
        let topLCorner = CGPoint(x: rect.minX, y: rect.minY)
        let topRCorner = CGPoint(x: rect.maxX, y: rect.minY)
        let bottomRCorner = CGPoint(x: rect.maxX, y: rect.maxY)
        let bottomLCorner = CGPoint(x: rect.minX, y: rect.maxY)
        let secondLCorner = CGPoint(x: rect.minX, y: rect.minY + gapBetweenStrings)
        let secondRCorner = CGPoint(x: rect.maxX, y: rect.minY + gapBetweenStrings)
        let thirdLCorner = CGPoint(x: rect.minX, y: rect.minY + 2 * gapBetweenStrings)
        let thirdRCorner = CGPoint(x: rect.maxX, y: rect.minY + 2 * gapBetweenStrings)
        let fourthLCorner = CGPoint(x: rect.minX, y: rect.minY + 3 * gapBetweenStrings)
        let fourthRCorner = CGPoint(x: rect.maxX, y: rect.minY + 3 * gapBetweenStrings)
        let fivethLCorner = CGPoint(x: rect.minX, y: rect.minY + 4 * gapBetweenStrings)
        let fivethRCorner = CGPoint(x: rect.maxX, y: rect.minY + 4 * gapBetweenStrings)

        var path = Path()
        path.move(to: topLCorner)
        path.addLine(to: topRCorner)
        path.addLine(to: bottomRCorner)
        path.addLine(to: bottomLCorner)
        path.addLine(to: topLCorner)
        path.move(to: secondLCorner)
        path.addLine(to: secondRCorner)
        path.move(to: thirdLCorner)
        path.addLine(to: thirdRCorner)
        path.move(to: fourthLCorner)
        path.addLine(to: fourthRCorner)
        path.move(to: fivethLCorner)
        path.addLine(to: fivethRCorner)
        for i in 1...5 {
            path.move(
                to: CGPoint(
                    x: rect.minX + CGFloat(i) * gapBetweenFrets,
                    y: rect.minY
                )
            )
            path.addLine(
                to: CGPoint(
                    x: rect.minX + CGFloat(i) * gapBetweenFrets,
                    y: rect.maxY
                )
            )
            path.closeSubpath()
        }
        return path
    }
}
