import Algorithms

struct Day03: AdventDay {
    var data: String
    
    var grid: [[Character]] {
        data.split(separator: "\n")
            .map { Array($0) }
        
    }
    
    func part1() -> Any {
        let staticGrid: [[Character]] = grid
        
        let width: Int = staticGrid.count
        let height: Int = staticGrid[0].count
        
        //let items: Int = width * height
        
        //print(grid)
        
        var squares: Int = 0
        
        //        for itemIndex in 0 ... items {
        //            let itemCoordinates: (x: Int, y: Int) = (
        //                width == 0 ? 0 : itemIndex / width,
        //                height == 0 ? 0 : itemIndex % height
        //                
        //            )
        //            
        //            let item: Character = grid[itemCoordinates.x][itemCoordinates.y]
        //            
        //            if item == "." { continue }
        //            
        //            print(itemCoordinates)
        //            
        //        }
        
        //        print("width:    \(width)")
        
        for x in 0 ... width - 1 {
            for y in 0 ... height - 1 {
                if staticGrid[x][y] == "." { continue }
                
                //                print("x:        \(x)")
                //                print("y:        \(y)")
                
                let largestCoord: Int = max(x, y)
                
                for diagonal in 1 ... width - largestCoord {
                    if largestCoord + diagonal + 1 > width { break }
                    
                    //                    print("check:  \(x + diagonal), \(y + diagonal)")
                    
                    if staticGrid[x + diagonal][y] == "#" && staticGrid[x][y + diagonal] == "#" && staticGrid[x + diagonal][y + diagonal] == "#" {
                        squares += 1
                        
                    }
                }
            }
        }
        
        return squares
        
    }
    
    func part2() -> Any {
        
        struct Square {
            var points: [(x: Int, y: Int)]
            
        }
        
        var squares: [Square] = []
        
        // check diagonal
        // if not fouund, go up a square and check again
        // repeat until reaching the top or outside of grid
        // then go back to diagonal and go to the left one square
        // repeat until reaching the side or outside the grid
        // increase diagonal
        
        let staticGrid: [[Character]] = grid
        
        let width: Int = staticGrid.count
        let height: Int = staticGrid[0].count
        
        for x in 0 ... width - 1 {
            for y in 0 ... height - 1 {
                //if staticGrid[x][y] == "." { continue }
//                
//                print("x:        \(x)")
//                print("y:        \(y)")
                
                let largestCoord: Int = max(x, y)
                
                for sideLength in 1 ... width - largestCoord {
                    if largestCoord + sideLength + 1 > width { break }
                    
//                    print("vu range: \(verticalUpRange)")
//                    print("hu range: \(horizontalUpRange)")
                    
                    // rotate up
                    for rotAngle in 0 ... sideLength - 1 {//min(verticalUpRange, horizontalUpRange, sideLength) {
                        let pointA: (x: Int, y: Int) = (x + rotAngle, y)
                        let pointB: (x: Int, y: Int) = (x + sideLength, y + rotAngle)
                        let pointC: (x: Int, y: Int) = (x + sideLength - rotAngle, y + sideLength)
                        let pointD: (x: Int, y: Int) = (x, y + sideLength - rotAngle)
                        
//                        print("rotAngle: \(rotAngle)")
                        
                        if staticGrid[pointA.x][pointA.y] == "#" &&
                            staticGrid[pointB.x][pointB.y] == "#" &&
                            staticGrid[pointC.x][pointC.y] == "#" &&
                            staticGrid[pointD.x][pointD.y] == "#" {
                            
//                            print("here!!")
                            
                            var wasFoundBefore: Bool = false
                            
                            for square in squares {
                                let squarePoints: [(x: Int, y: Int)] = square.points
                                
                                if (squarePoints.contains(where: { $0 == pointA }) && 
                                    squarePoints.contains(where: { $0 == pointB }) &&
                                    squarePoints.contains(where: { $0 == pointC }) &&
                                    squarePoints.contains(where: { $0 == pointD })) {
                                    
                                    wasFoundBefore = true
                                    
//                                    print("here!")
                                    
                                }
                            }
                            
                            if !wasFoundBefore {
                                squares.append(Square(points: [pointA, pointB, pointC, pointD]))
                                
                            }
                        }
                    }
                    
                    for rotAngle in 0 ... sideLength - 1 {//min(verticalDownRange, horizontalDownRange, sideLength, y) {
//                        let rotX: Int = x - rotAngle
//                        let rotY: Int = y - rotAngle
                        
//                        print(x, y)
//                        print(rotAngle)
//                        print(rotX, rotY)
                        
                        let pointA: (x: Int, y: Int) = (x, y + rotAngle)
                        let pointB: (x: Int, y: Int) = (x + sideLength - rotAngle, y)
                        let pointC: (x: Int, y: Int) = (x + sideLength, y + sideLength - rotAngle)
                        let pointD: (x: Int, y: Int) = (x + rotAngle, y + sideLength)
                        
//                        print("d rotAngle: \(rotAngle)")
//                        print("sideLength: \(sideLength)")
//                        print(pointA, pointB, pointC, pointD)
                        
                        if staticGrid[pointA.x][pointA.y] == "#" &&
                            staticGrid[pointB.x][pointB.y] == "#" &&
                            staticGrid[pointC.x][pointC.y] == "#" &&
                            staticGrid[pointD.x][pointD.y] == "#" {
                            
//                            print("here!!")
                            
                            var wasFoundBefore: Bool = false
                            
                            for square in squares {
                                let squarePoints: [(x: Int, y: Int)] = square.points
                                
                                if (squarePoints.contains(where: { $0 == pointA }) && 
                                    squarePoints.contains(where: { $0 == pointB }) &&
                                    squarePoints.contains(where: { $0 == pointC }) &&
                                    squarePoints.contains(where: { $0 == pointD })) {
                                    
                                    wasFoundBefore = true
                                    
//                                    print("something!")
                                    
                                }
                            }
                            
                            if !wasFoundBefore {
                                squares.append(Square(points: [pointA, pointB, pointC, pointD]))
                                
                            }
                        }
                    }
                }
            }
        }
        
        return squares.count
        
    }
}
