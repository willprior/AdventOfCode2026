import Foundation

enum Condition: Equatable {
    case Pass
    case GreaterThan(Int)
    case LessThan(Int)
}

enum Operation: Equatable {
    case Add
    case SubtractFrom
}

struct Instruction: Equatable {
    let operation: Operation
    let value: Int
    let condition: Condition
}


@main
struct Day11 {

    static func parseInstruction(_ sourceLine: String) -> Instruction {
        let parts = /acc = (acc|-?\d+) [+-] (acc|-?\d+)( if acc ([<>]) (-?\d+))?/
        let match = try! parts.wholeMatch(in: sourceLine)!
        
        let condition = if match.3 != nil {
            if match.4 == "<" {
                Condition.LessThan(Int(match.5!)!)
            } else {
                Condition.GreaterThan(Int(match.5!)!)
            }
        } else {
            Condition.Pass
        }

        if match.1 == "acc" {
            return Instruction(operation: .Add, value: Int(match.2)!, condition: condition)
        } else {
            return Instruction(operation: .SubtractFrom, value: Int(match.1)!, condition: 
            condition)
        }
    }

    static func parseProgram(_ source: String) -> [Instruction] {
        return Array(source.split(separator: "\n").map({parseInstruction(String($0))}))
    }

    static func runProgram(program: [Instruction], initialValue: Int) -> Int {
        var acc = initialValue
        for instruction in program {
            switch instruction.condition {
                case .GreaterThan(let value):
                    if acc <= value {
                        continue
                    }
                case .LessThan(let value):
                    if acc >= value {
                        continue
                    }
                case .Pass:
                    break
            }


            switch instruction.operation {
                case .Add:
                    acc = acc + instruction.value
                case .SubtractFrom:
                    acc = instruction.value - acc
            }
        }
        return acc
    }

    static func main() {
        do {
            let input = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            let program = parseProgram(input)
            print("\(runProgram(program: program, initialValue: 412))")
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
