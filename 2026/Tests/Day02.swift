import Testing

@testable import AdventOfCode

struct Day02Tests {
    // Part 1 examples provided in the challenge question: (program, expected distance)
    static let part1Examples: [(program: String, distance: Int)] = [
        ("obbvb", 16),
        ("roygbv", 11),
        ("vbgyor", 30),
        ("vvvvvv", 35)
        
    ]
    
    // Part 2 examples provided in the challenge question: (program, expected distance once rearranged)
    static let part2Examples: [(program: String, distance: Int)] = [
        ("rybryb", 32),
        ("vrvbvg", 33),
        ("groovyyoyo", 55),
        ("roygbvroygbvroygbv", 103)
        
    ]
    
    @Test(arguments: part1Examples)
    func testPart1(program: String, distance: Int) async throws {
        let challenge = Day02(data: program)
        #expect(String(describing: challenge.part1()) == String(describing: distance))
        
    }
    
    @Test(arguments: part2Examples)
    func testPart2(program: String, distance: Int) async throws {
        let challenge = Day02(data: program)
        #expect(String(describing: challenge.part2()) == String(describing: distance))
        
    }
}
