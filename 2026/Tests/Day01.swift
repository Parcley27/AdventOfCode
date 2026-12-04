import Testing

@testable import AdventOfCode

struct Day01Tests {
    // Smoke test data provided in the challenge question
    let testData = """
        57
        57
        55
        57
        76
        78
        57
        45
        43
        78
        43
        76
        43
        78
        57
        45
        57
        76
        43
        43
        76
        """
    
    @Test func testPart1() async throws {
        let challenge = Day01(data: testData)
        #expect(String(describing: challenge.part1()) == String(describing: 186276))
        
    }
    
    @Test func testPart2() async throws {
        let challenge = Day01(data: testData)
        #expect(String(describing: challenge.part2()) == String(describing: 193050))
        
    }
}
