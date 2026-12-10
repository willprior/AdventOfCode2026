import Testing
@testable import Day9

@Test func updates_empty_square() async throws {
    let board = Array2D(values:"""
        ..
        ..
        """, defaultValue:"#")

    let updates = Day9.getUpdates(for: board)
    #expect(updates.count == 4)
    #expect(updates[0] == (0, 0, "F"))
    #expect(updates[1] == (0, 1, "7"))
    #expect(updates[2] == (1, 0, "L"))
    #expect(updates[3] == (1, 1, "J"))
}

@Test func updates_complete_square() async throws {
    let board = Array2D(values:"""
        F7
        LJ
        """, defaultValue:"#")

    let updates = Day9.getUpdates(for: board)
    #expect(updates.count == 0)
}

@Test func updates_constrainted() async throws {
    let board = Array2D(values:"""
        ...
        -.-
        ...
        """, defaultValue:"#")

    let updates = Day9.getUpdates(for: board)
    #expect(updates.count == 1)
    #expect(updates[0] == (1, 1, "-"))
}

@Test func update_board() async throws {
    var board = Array2D(values:"""
        ..
        ..
        """, defaultValue:"#")

    board.set(0, 0, to:"#")

    #expect(board == Array2D(values:"""
        #.
        ..
        """, defaultValue:"#"))
}

@Test func fill_example() async throws {
    var board = Array2D(values:"""
        ...#..
        ......
        F...F.
        L..7..
        ......
        ...#..
        """, defaultValue:"#")

    Day9.fill_simple(&board)

    #expect(board == Array2D(values:"""
                    F-7#F7
                    L.....
                    F..JF.
                    L..7..
                    F.....
                    L-J#LJ
                    """, defaultValue:"#"))
}

@Test func time_taken_small() async throws {
    let board = Array2D(values:"""
                F-7
                |#|
                L-J
                """, defaultValue:"#")

    #expect(Day9.compute_timing(for: board) == 50104)
}

@Test func fill_larger_example() async throws {
    var board = Array2D(values:"""
        ..........
        .|.F..|...
        ..|....-..
        ...L.F-..J
        L...#...-.
        .....-...|
        ..7#L..|..
        |.........
        ..||..-.-.
        ..........
        """, defaultValue:"#")

    Day9.fill_simple(&board)

    #expect(board == Array2D(values:"""
                    F7F-.....7
                    |||F..|L..
                    ..||FJL-..
                    ...LJF-..J
                    L..7#L..-7
                    F..JF-.F7|
                    |F7#L..|||
                    |||F...JLJ
                    ||||..---7
                    LJLJL----J
                    """, defaultValue:"#"))

    #expect(Day9.compute_timing(for: board) == 1853455)
}
