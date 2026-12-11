import Testing
@testable import Day11

@Test func parse_instruction() async throws {
    #expect(Day11.parseInstruction("acc = acc + 34 if acc < 78") == Instruction(operation: .Add, value: 34, condition: .LessThan(78)))
    #expect(Day11.parseInstruction("acc = -56 - acc") == Instruction(operation: .SubtractFrom, value: -56, condition: .Pass))
    #expect(Day11.parseInstruction("acc = acc + -765 if acc > -12") == Instruction(operation: .Add, value: -765, condition: .GreaterThan(-12)))
}
