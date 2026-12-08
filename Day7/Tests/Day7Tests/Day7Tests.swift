import Testing
@testable import Day7

@Test func parse_individual_directions() async throws {
    let at = Day7.parse_direction("A is at 10606,13707")
    let between = Day7.parse_direction("SHOVEL is between F and C")
    let from = Day7.parse_direction("B is +17,-161 from A")
    
    #expect(at == ("A", Direction.At(x: 10606, y: 13707)))
    #expect(between == ("SHOVEL", Direction.Between(node1: "F", node2: "C")))
    #expect(from == ("B", Direction.From(node: "A", dx: 17, dy: -161)))
}

@Test func parse_all_directions() async throws {
    let input = """
        A is at 10606,13707
        B is +17,-161 from A
        C is -91,+60 from D
        E is at 10379,13888
        G is +0,-0 from H
        SHOVEL is between F and C
        F is at 9960,13817
        D is between E and B
        """
    let directions = Day7.parse_all_directions(input)

    #expect(directions.count == 9)
    #expect(directions["G"] == Direction.From(node: "H", dx: 0, dy: 0))
}

@Test func example() async throws {
    let input = """
        A is at 10606,13707
        B is +17,-161 from A
        C is -91,+60 from D
        E is at 10379,13888
        G is +0,-0 from H
        SHOVEL is between F and C
        F is at 9960,13817
        D is between E and B
        """
    let directions = Day7.parse_all_directions(input)
    let location = Day7.find(item: "SHOVEL", using: directions)

    #expect(location == (10185, 13797))
}