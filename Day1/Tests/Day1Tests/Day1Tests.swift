import Testing
@testable import Day1

@Test func mostFrequent() async throws {
    #expect(Day1.threeMostFrequent([1, 2, 1, 2, 2, 5]) == [2, 1, 5])
}

@Test func simpleSolution() async throws {
    #expect(Day1.solve([1, 2, 2, 5]) == 10)
}

let exampleInput = [
    57,
    57,
    55,
    57,
    76,
    78,
    57,
    45,
    43,
    78,
    43,
    76,
    43,
    78,
    57,
    45,
    57,
    76,
    43,
    43,
    76
]

@Test func exampleMostFrequent() async throws {
    #expect(Set<Int>(Day1.threeMostFrequent(exampleInput)) == Set<Int>([76, 57, 43]))
}

@Test func exampleLeastFrequent() async throws {
    #expect(Set<Int>(Day1.threeLeastFrequent(exampleInput)) == Set<Int>([45, 78, 55]))
}

@Test func exampleSolution() async throws {
    #expect(Day1.solve(exampleInput) == 186276)
}

@Test func exampleSolution2() async throws {
    #expect(Day1.solve2(exampleInput) == 193050)
}

