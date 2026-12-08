import Testing
@testable import Day6

@Test func parse_example() async throws {
    let input = """
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
        """
    
    let nodes = Day6.parseInput(input)
    #expect(nodes.count == 9)
    #expect(nodes.filter({$1.count == 2}).count == 4)
    #expect(nodes.filter({$1.count == 3}).count == 4)
    #expect(nodes.filter({$1.count == 4}).count == 1)
}

@Test func build_first_row() async throws {
    let input = """
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
        """
    
    let nodes = Day6.parseInput(input)
    let firstRow = Day6.buildFirstRow(nodes)

    #expect(firstRow.count == 3)
}

@Test func build_second_row() async throws {
    let input = """
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
        """
    
    let nodes = Day6.parseInput(input)
    let firstRow = Day6.buildFirstRow(nodes)
    let secondRow = Day6.buildSecondRow(previousRow: firstRow, nodes: nodes)

    #expect(secondRow.count == 3)
}

@Test func build_next_row() async throws {
    let input = """
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
        """
    
    let nodes = Day6.parseInput(input)
    let firstRow = Day6.buildFirstRow(nodes)
    let secondRow = Day6.buildSecondRow(previousRow: firstRow, nodes: nodes)
    let firstOfNextRow = Day6.firstOfNextRow(previousRow: secondRow, firstOfRowBeforePrevious: firstRow.first!, nodes: nodes)
    
    #expect(firstOfNextRow != nil)

    let nextRow = Day6.buildNextRow(previousRow: secondRow, first: firstOfNextRow!, nodes: nodes)

    #expect(nextRow.count == 3)

    let nextFirstOfNextRow = Day6.firstOfNextRow(previousRow: nextRow, firstOfRowBeforePrevious: secondRow.first!, nodes: nodes)

    #expect(nextFirstOfNextRow == nil)
}

@Test func solve() async throws {
    let input = """
        7-8
        6-9,8
        1-4,6
        5-7,6,2
        9-2,4
        3-1
        8-3
        """

    #expect(Day6.findCentreNode(Day6.parseInput(input)) == 6)
}