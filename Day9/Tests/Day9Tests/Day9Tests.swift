import Testing
@testable import Day9

@Test func updates_empty_square() async throws {
    let board = Array2D(values:"""
        ..
        ..
        """, defaultValue:"#")

    let updates = Day9.updates(for: board)
    #expect(updates.count == 4)   
    #expect(updates[0] == (0, 0, "F"))
    #expect(updates[1] == (0, 1, "7"))
    #expect(updates[2] == (1, 0, "L"))
    #expect(updates[3] == (1, 1, "J"))
}

@Test func updates_constrainted() async throws {
    let board = Array2D(values:"""
        ...
        -.-
        ...
        """, defaultValue:"#")

    let updates = Day9.updates(for: board)
    #expect(updates.count == 1)
}
