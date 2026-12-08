import Testing
@testable import Day3

@Test func example1() async throws {

    let input1 = """
        #...#
        .....
        .....
        .....
        #...#
        """

    #expect(Day3.solve(input1) == 1)

    let input2 = """
        .#..#
        .....
        .....
        .#..#
        .....
        """

    #expect(Day3.solve(input2) == 1)

    let input3 = """
        .....
        .....
        .##..
        .##..
        .....
        """

    #expect(Day3.solve(input3) == 1)

    let input4 = """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """

    #expect(Day3.solve(input4) == 1)
}

@Test func examples_with_2() async throws {

    let input1 = """
        #..#
        .##.
        .##.
        #..#
        """

    #expect(Day3.solve(input1) == 2)

    let input2 = """
        #...#
        .....
        ..#.#
        .....
        #.#.#
        """

    #expect(Day3.solve(input2) == 2)

    let input3 = """
        #...#..
        .......
        ..#...#
        .......
        #...#..
        .......
        ..#...#
        """

    #expect(Day3.solve(input3) == 2)

    let input4 = """
        .##..
        .##.#
        .....
        #.##.
        ..##.
        """
    
    #expect(Day3.solve(input4) == 2)    
}


@Test func examples_with_5() async throws {

    let input = """
        #.#.#
        .....
        #.#.#
        .....
        #.#.#
        """
    
    #expect(Day3.solve(input) == 5)   
}

@Test func examples_with_30() async throws {

    let input = """
        #####
        #####
        #####
        #####
        #####
        """
    
    #expect(Day3.solve(input) == 30)   
}

@Test func part2_example1() async throws {

    let input1 = """
        .#...
        ....#
        .....
        #....
        ...#.
        """

    #expect(Day3.solve2(input1) == 1)

    let input2 = """
        ..#..
        .....
        #...#
        .....
        ..#..
        """

    #expect(Day3.solve2(input2) == 1)

    let input3 = """
        ....#..
        .......
        #......
        .......
        ......#
        .......
        ..#....
        """

    #expect(Day3.solve2(input3) == 1)
}

@Test func part2_example6() async throws {

    let input1 = """
        #..#..#
        .......
        .......
        #..#..#
        .......
        .......
        #..#..#
        """

    #expect(Day3.solve2(input1) == 6)

    let input2 = """
        ..#....
        ....#..
        .#....#
        ...#...
        #....#.
        ..#....
        ....#..
        """

    #expect(Day3.solve2(input2) == 6)
}

@Test func part2_example5() async throws {

    let input1 = """
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """

    #expect(Day3.solve2(input1) == 5)
}

@Test func part2_example196() async throws {

    let input1 = """
        #######
        #######
        #######
        #######
        #######
        #######
        #######
        """

    #expect(Day3.solve2(input1) == 196)
}




