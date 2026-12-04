import Algorithms

struct Day01: AdventDay {
    // Save your data in a corresponding text file in the `Data` directory.
    var data: String
  
    // Splits input data into its component parts and convert from string
    var entities: [Int] {
        data.split(separator: "\n")
            .compactMap { Int($0.trimmingCharacters(in: .whitespaces)) }
        
    }
  
    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        var occurrences: [Int: Int] = [:]
        
        for idx in entities {
            let times: Int? = occurrences[idx]
            
            if times == nil {
                occurrences[idx] = 1
                
            } else {
                occurrences[idx] = times! + 1
                
            }
        }
        
        let sortedOccurrences: [(key: Int, value: Int)] = occurrences.sorted { $0.value > $1.value }
        
        let top3: [(key: Int, value: Int)] = Array(sortedOccurrences.prefix(3))
        
        var maxProduct = 1
        
        for (key, _) in top3 {
            maxProduct *= key
            
        }
        
        return maxProduct
        
    }
  
    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        var occurrences: [Int: Int] = [:]
        
        for idx in entities {
            let times: Int? = occurrences[idx]
            
            if times == nil {
                occurrences[idx] = 1
                
            } else {
                occurrences[idx] = times! + 1
                
            }
        }
        
        let sortedOccurrences: [(key: Int, value: Int)] = occurrences.sorted { $0.value > $1.value }
        
        let top3: [(key: Int, value: Int)] = Array(sortedOccurrences.suffix(3))
        
        var minProduct = 1
        
        for (key, _) in top3 {
            minProduct *= key
            
        }
        
        return minProduct
        
    }
}
