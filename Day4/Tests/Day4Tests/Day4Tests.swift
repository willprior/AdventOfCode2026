import Testing
@testable import Day4

@Test func simple_recurrence() async throws {
    #expect(Day4.shortest_sequence("r??") == 1)
}

@Test func simple_full_sequence() async throws {
    #expect(Day4.shortest_sequence("rgb") == 3)
}

@Test func simple_repeated() async throws {
    #expect(Day4.shortest_sequence("rgbrgb") == 3)
}

@Test func part1_examples() async throws {
    #expect(Day4.shortest_sequence("rgbrgbrgbr") == 3)
    #expect(Day4.shortest_sequence("?rv") == 2)
    #expect(Day4.shortest_sequence("o??v???y") == 5)
    #expect(Day4.shortest_sequence("??bg?v??") == 4)
    #expect(Day4.shortest_sequence("??b?????") == 1)
    #expect(Day4.shortest_sequence("???") == 1)
}

@Test func part1_complete() async throws {
    let input = [
        "rgbrgbrgbr",
        "?rv",
        "o??v???y",
        "??bg?v??",
        "??b?????",
        "???"
    ]
    #expect(Day4.solve(input) == 16)
}

@Test func part2_complete() async throws {
    let input = [
        "rro??" +
        "?g" +
        "?g???" +
        "??r?????" +
        "??g?" +
        "??" +
        "yy?v?o" +
        "???v" +
        "b?g??" +
        "?y??v?or" +
        "????r?o" +
        "??" +
        "?????" +
        "?r??v?r"
    ]
    #expect(Day4.solve(input) == 16)
}
