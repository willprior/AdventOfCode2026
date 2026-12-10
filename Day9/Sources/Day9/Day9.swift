import Foundation

struct Array2D: Equatable, CustomStringConvertible {
    var data: [Character]
    let defaultValue: Character
    let width, height: Int

    init(values: String, defaultValue: Character) {
        let lines = values.split(separator:"\n")
        self.width = lines.reduce(0, {max($0, $1.count)})
        self.height = lines.count
        self.data = Array(repeating: defaultValue, count: width * height)
        self.defaultValue = defaultValue

        for row in 0..<height {
            for (column, c) in lines[row].enumerated() {
                data[row * width + column] = c
            }
        }
    }

    func at(_ row: Int, _ column: Int) -> Character {
        if row < 0 || row >= width || column < 0 || column >= height {
            return self.defaultValue
        }
        return data[row * width + column]
    }

    mutating func set(_ row: Int, _ column: Int, to value: Character)  {
        if row < 0 || row >= width || column < 0 || column >= height {
            return
        }
        data[row * width + column] = value
    }

    func forEach(_ fn: (Int, Int, Character) -> Void) {
        for row in 0..<height {
            for column in 0..<width {
                fn(row, column, data[row * width + column])
            }
        }
    }

    func findFirstIndex(_ fn: (Int, Int, Character) -> Bool) -> (Int, Int)? {
        for row in 0..<height {
            for column in 0..<width {
                if fn(row, column, data[row * width + column]) {
                    return (row, column)
                }
            }
        }
        return nil
    }

    var description: String {
        var str = ""
        for row in 0..<height {
            str += String(data[(row * width)..<((row+1)*width)])
            str += "\n"
        }
        return str
    }
}

@main
struct Day9 {

    static func isConnectable(_ dx: Int, _ dy: Int, _ value: Character) -> (Bool, Bool) {
        switch value {
            case ".":
                return (true, false)
            case "F" where dx == -1 || dy == -1:
                return (true, true)
            case "7" where dx == 1 || dy == -1:
                return (true, true)
            case "L" where dx == -1 || dy == 1:
                return (true, true)
            case "J" where dx == 1 || dy == 1:
                return (true, true)
            case "|" where dx == 0:
                return (true, true)
            case "-" where dy == 0:
                return (true, true)
            default:
                return (false, false)
        }
    }

    static func traceToConnectDirections(_ dx1: Int, _ dy1: Int, _ dx2: Int, _ dy2: Int) -> Character {
        if dx1 < 0 {
            if dy2 > 0 {
                return "7"
            } else if dy2 < 0 {
                return "J"
            } else if dx2 > 0 {
                return "-"
            }
        } else if dx1 > 0 {
            if dy2 > 0 {
                return "F"
            } else if dy2 < 0 {
                return "L"
            } else if dx2 < 0 {
                return "-"
            }
        } else if dy1 < 0 {
            if dx2 < 0 {
                return "J"
            } else if dx2 > 0 {
                return "L"
            } else if dy2 > 0 {
                return "|"
            }
        } else if dy1 > 0 {
            if dx2 < 0 {
                return "7"
            } else if dx2 > 0 {
                return "F"
            } else if dy2 < 0 {
                return "|"
            }
        }

        return "*"
    }

    static func getUpdates(for board: Array2D) -> [(Int, Int, Character)] {
        var updates: [(Int, Int, Character)] = []
        board.forEach({(row, column, value) in

            if value != "." {
                return
            }

            var connectable: [(Int, Int)] = []
            var connectableToWire: [(Int, Int)] = []
            for (dx, dy) in [(-1, 0), (0, -1), (1, 0), (0, 1)] {
                if case let (true, toWire) = isConnectable(dx, dy, board.at(row + dy, column + dx)) {
                    connectable.append((dx, dy))
                    if toWire {
                        connectableToWire.append((dx,dy))
                    }
                }
            }

            if connectableToWire.count == 2 {
                updates.append((row, column, traceToConnectDirections(connectableToWire[0].0, connectableToWire[0].1, connectableToWire[1].0, connectableToWire[1].1)))
            } else if connectable.count == 2 {
                updates.append((row, column, traceToConnectDirections(connectable[0].0, connectable[0].1, connectable[1].0, connectable[1].1)))
            }
        })
        return updates
    }

    static func fill_simple(_ board: inout Array2D) {
        var updates = getUpdates(for:board)

        var rounds = 0
        while updates.count > 0 && rounds < 30 {
            for case let (row, column, trace) in updates {
                board.set(row, column, to: trace)
            }
            updates = getUpdates(for:board)
            rounds += 1
        }
    }

    static func compute_timing(for board: Array2D) -> Int {
        var total = 0
        board.forEach({(row, column, value) in
            let typeTime = switch value {
                case "|": 2
                case "-": 3
                case "F": 5
                case "7": 7
                case "L": 11
                case "J": 13
                default: 0
            }
            let positionTime = 1 + column * 1000 + row
            total += typeTime * positionTime
        })
        return total
    }

    static func main() {
        do {
            let input = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            var board = Array2D(values: input, defaultValue: "#")
            fill_simple(&board)
            print("Solution1: \(compute_timing(for: board))")
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
