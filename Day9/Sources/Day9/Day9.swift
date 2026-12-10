

struct Array2D {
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
}

@main
struct Day9 {

    static func isConnectable(_ dx: Int, _ dy: Int, _ value: Character) -> Bool {
        switch value {
            case ".":
                return true
            case "F" where dx == -1 || dy == -1:
                return true
            case "7" where dx == 1 || dy == -1:
                return true
            case "L" where dx == -1 || dy == 1:
                return true
            case "J" where dx == 1 || dy == 1:
                return true
            case "|" where dx == 0:
                return true
            case "-" where dy == 0:
                return true
            default:
                return false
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

    static func updates(for board: Array2D) -> [(Int, Int, Character)] {
        var updates: [(Int, Int, Character)] = []
        board.forEach({(row, column, value) in
            var connectable: [(Int, Int)] = []
            for (dx, dy) in [(-1, 0), (0, -1), (1, 0), (0, 1)] {
                if isConnectable(dx, dy, board.at(row + dy, column + dx)) {
                    connectable.append((dx, dy))
                }
            }

            if connectable.count == 2 {
                updates.append((row, column, traceToConnectDirections(connectable[0].0, connectable[0].1, connectable[1].0, connectable[1].1)))
            }
        })
        return updates
    }

    static func main() {
        print("Hello, world!")
    }
}
