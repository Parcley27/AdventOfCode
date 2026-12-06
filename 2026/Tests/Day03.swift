import Testing

@testable import AdventOfCode

struct Day03Tests {
    static let part1Examples: [(program: String, squares: Int)] = [
        ("""
            #...#
            .....
            .....
            .....
            #...#
            """, 1),
        ("""
            .#..#
            .....
            .....
            .#..#
            .....
            """, 1),
        ("""
            .....
            .....
            .##..
            .##..
            .....
            """, 1),
        ("""
            #.###
            .##.#
            ##.##
            .#.#.
            .##.#
            """, 1),
        ("""
            #..#
            .##.
            .##.
            #..#
            """, 2),
        ("""
            #...#
            .....
            ..#.#
            .....
            #.#.#
            """, 2),
        ("""
            #...#..
            .......
            ..#...#
            .......
            #...#..
            .......
            ..#...#
            """, 2),
        ("""
            .##..
            .##.#
            .....
            #.##.
            ..##.
            """, 2),
         ("""
            #.#.#
            .....
            #.#.#
            .....
            #.#.#
            """, 5)
        
    ]
    
    // Part 2 examples provided in the challenge question: (program, expected distance once rearranged)
    static let part2Examples: [(program: String, squares: Int)] = [
        ("""
            #...#
            .....
            .....
            .....
            #...#
            """, 1),
        ("""
            .#...
            ....#
            .....
            #....
            ...#.
            """, 1),
        ("""
            ..#..
            .....
            #...#
            .....
            ..#..
            """, 1),
        ("""
            ....#..
            .......
            #......
            .......
            ......#
            .......
            ..#....
            """, 1),
        ("""
            #..#..#
            .......
            .......
            #..#..#
            .......
            .......
            #..#..#
            """, 6),
        ("""
            ..#....
            ....#..
            .#....#
            ...#...
            #....#.
            ..#....
            ....#..
            """, 6),
        ("""
            #.###
            .##.#
            ##.##
            .#.#.
            .##.#
            """, 5),
        ("""
            #######
            #######
            #######
            #######
            #######
            #######
            #######
            """, 196),
        
    ]
    
    @Test(arguments: part1Examples)
    func testPart1(program: String, squareCount: Int) async throws {
        let challenge = Day03(data: program)
        #expect(String(describing: challenge.part1()) == String(describing: squareCount))
        
    }
    
    @Test(arguments: part2Examples)
    func testPart2(program: String, squareCount: Int) async throws {
        let challenge = Day03(data: program)
        #expect(String(describing: challenge.part2()) == String(describing: squareCount))
        
    }
}
