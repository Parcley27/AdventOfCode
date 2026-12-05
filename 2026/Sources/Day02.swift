import Algorithms

struct Day02: AdventDay {
    var data: String
  
    var directions: [Character] {
        Array(data.trimmingCharacters(in: .whitespacesAndNewlines))
        
    }
    
    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        let pattern: String = "roygbv"
        
        let patternList: [Character] = Array(pattern + pattern)
        
        var distance: Int = 0
        
        var lastPosition: Character = "r"
        
        for direction in directions {
            let homeIndex: Int = patternList.firstIndex(of: lastPosition)!
            
            let nextPatternList: [Character] = Array(patternList.suffix(from: homeIndex + 1))
            
            let targetIndex: Int = nextPatternList.firstIndex(of: direction)!
            
            let travelledDistance: Int = targetIndex + 1
            
            distance += travelledDistance
            
            //print("\(lastPosition) -> \(direction): \(travelledDistance)")
            
            lastPosition = direction
            
        }
        
        return distance
        
    }
    
    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        let pattern: String = "roygbv"
        let patternCount: Int = 6
        
        let patternList: [Character] = Array(pattern + pattern)
        
        var directionsCopy: [Character] = directions
        
        let directionCount: Int = directions.count
        
        var distance: Int = 0
        
        var currentPosition: Character = "r"
        
        func rankedDistances(for direction: Character) -> [Character] {
            let homeIndex: Int = patternList.firstIndex(of: direction)!
            
            let nextPatternList: [Character] = Array(patternList.suffix(from: homeIndex).prefix(patternCount))
            
            let _: [Character] = Array(nextPatternList.reversed())
            
            return nextPatternList
            
        }
        
        for _ in 0 ... directionCount - 1 {
            let rankedTargets: [Character] = rankedDistances(for: currentPosition)
            
            for attemptIndex in 0 ... patternCount - 1 {
                //print(attemptIndex)
                
                let attempt: Character = rankedTargets[attemptIndex]
                //print(rankedTargets)
                
                if directionsCopy.contains(attempt) {
                    let index: Int = directionsCopy.firstIndex(of: attempt)!
                    
                    directionsCopy.remove(at: index)
                    
                    let travelledDistance: Int = 6 - attemptIndex
                    
//                    print("curr pos: \(currentPosition)")
//                    print("new dist: \(travelledDistance)")
//                    print("next pos: \(attempt)")
                    
                    distance += travelledDistance
                    currentPosition = attempt
                    
                    break
                    
                }
            }
        }
        
        return distance
        
    }
}
