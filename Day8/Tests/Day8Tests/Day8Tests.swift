import Testing
@testable import Day8

@Test func unpack_base() async throws {
    let seed = Array("abcde")

    #expect(Day8.unpack_password(seed, at: 0) == "a")
    #expect(Day8.unpack_password(seed, at: 1) == "b")
    #expect(Day8.unpack_password(seed, at: 2) == "c")
    #expect(Day8.unpack_password(seed, at: 3) == "d")
    #expect(Day8.unpack_password(seed, at: 4) == "e")
}

@Test func unpack_1() async throws {
    let seed = Array("abcde")

    #expect(Day8.unpack_password(seed, at: 0) == "a")
    #expect(Day8.unpack_password(seed, at: 1) == "b")
    #expect(Day8.unpack_password(seed, at: 2) == "c")
    #expect(Day8.unpack_password(seed, at: 3) == "d")
    #expect(Day8.unpack_password(seed, at: 4) == "e")
    #expect(Day8.unpack_password(seed, at: 5) == "a")
}

@Test func unpack_2() async throws {
    let seed = Array("abcde")

    #expect(Day8.unpack_password(seed, at: 0) == "a")
    #expect(Day8.unpack_password(seed, at: 1) == "b")
    #expect(Day8.unpack_password(seed, at: 2) == "c")
    #expect(Day8.unpack_password(seed, at: 3) == "d")
    #expect(Day8.unpack_password(seed, at: 4) == "e")
    #expect(Day8.unpack_password(seed, at: 5) == "a")
    #expect(Day8.unpack_password(seed, at: 6) == "c")
    #expect(Day8.unpack_password(seed, at: 7) == "b") 
}

@Test func unpack_3() async throws {
    let seed = Array("abcde")

    #expect(Day8.unpack_password(seed, at: 0) == "a")
    #expect(Day8.unpack_password(seed, at: 1) == "b")
    #expect(Day8.unpack_password(seed, at: 2) == "c")
    #expect(Day8.unpack_password(seed, at: 3) == "d")
    #expect(Day8.unpack_password(seed, at: 4) == "e")
    #expect(Day8.unpack_password(seed, at: 5) == "a")
    #expect(Day8.unpack_password(seed, at: 6) == "c")
    #expect(Day8.unpack_password(seed, at: 7) == "b") 
    #expect(Day8.unpack_password(seed, at: 8) == "e")
    #expect(Day8.unpack_password(seed, at: 9) == "d")
    #expect(Day8.unpack_password(seed, at: 10) == "c")
}

@Test func example() async throws {
    let seed = Array("abcde")

    var result: [Character] = []
    for i in 59..<67 {
        result.append(Day8.unpack_password(seed, at: i))
    }

    #expect(result == Array("dceacbed"))
}
