import Testing
@testable import Day2

@Test func computDistancesSingle() async throws {
    let distances = Day2.computeDistanceTable(forWaypointOrder:"r");
    #expect(distances["r"]!["r"]! == 1)
}

@Test func computDistancesCouple() async throws {
    let distances = Day2.computeDistanceTable(forWaypointOrder:"ro");
    #expect(distances["r"]!["r"]! == 2)
    #expect(distances["r"]!["o"]! == 1)
    #expect(distances["o"]!["r"]! == 1)
    #expect(distances["o"]!["o"]! == 2)
}

@Test func simpleProgram() async throws {
    #expect(Day2.solve("rror", waypointOrder:"ro") == 6)
}

@Test func examples() async throws {
    #expect(Day2.solve("roygbv", waypointOrder:"roygbv") == 11)
    #expect(Day2.solve("vbgyor", waypointOrder:"roygbv") == 30)
    #expect(Day2.solve("vvvvvv", waypointOrder:"roygbv") == 35)
}

@Test func example_step_by_step() async throws {
    #expect(Day2.solve("v", waypointOrder:"roygbv") == 5)
    #expect(Day2.solve("vb", waypointOrder:"roygbv") == 10)
    #expect(Day2.solve("vbg", waypointOrder:"roygbv") == 15)
    #expect(Day2.solve("vbgy", waypointOrder:"roygbv") == 20)
    #expect(Day2.solve("vbgyo", waypointOrder:"roygbv") == 25)
    #expect(Day2.solve("vbgyor", waypointOrder:"roygbv") == 30)
}

@Test func part2_examples() async throws {
    #expect(Day2.solve2("vrvbvg", waypointOrder:"roygbv") == 33)
    #expect(Day2.solve2("groovyyoyo", waypointOrder:"roygbv") == 55)
    #expect(Day2.solve2("roygbvroygbvroygbv", waypointOrder:"roygbv") == 103)
}
