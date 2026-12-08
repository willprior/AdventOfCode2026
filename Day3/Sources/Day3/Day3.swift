import Foundation

@main
struct Day3 {
    static func solve(_ input: String) -> Int {
        var total = 0
        var seen: [Int: Set<Int>] = [:]

        for (y, line) in input.split(separator:"\n").enumerated() {
            for (x, char) in line.enumerated() {
                if char != "#" {
                    continue
                }
                
                let diag = x - y
                let cross = x + y

                var alreadyOnDiag = seen[diag] ?? Set<Int>()

                for prevCross in alreadyOnDiag {
                    let size = cross - prevCross
                    let port = diag + size / 2
                    let starboard = diag - size / 2
                    let centre = cross - size / 2
                    if let portCross = seen[port] {
                        if let startboardCross = seen[starboard] {
                            if portCross.contains(centre) && startboardCross.contains(centre) {
                                total += 1
                            }
                        }
                    }
                }

                alreadyOnDiag.insert(cross)
                seen[diag] = alreadyOnDiag
            }
        }

        return total
    }

    static func solve2(_ input: String) -> Int {
        var rows: [Int:Set<Int>] = [:]

        for (y, line) in input.split(separator:"\n").enumerated() {
        
            var row: Set<Int> = []  
            for (x, char) in line.enumerated() {
                if char != "#" {
                    continue
                }
                row.insert(x)
            }

            rows[y] = row
        }

        // Now I have a map of every tree
        var total = 0

        for (y, row) in rows {
            for x in row {
                for (other_y, other_row) in rows {
                    for other_x in other_row {
                        let edge1_dx = other_x - x
                        let edge1_dy = other_y - y

                        if edge1_dx == 0 && edge1_dy == 0 {
                            continue
                        }

                        let edge2_dx = -edge1_dy
                        let edge2_dy = edge1_dx

                        let has_opposite1 = (rows[y + edge2_dy] ?? Set<Int>()).contains(x + edge2_dx)
                        let has_opposite2 = (rows[other_y + edge2_dy] ?? Set<Int>()).contains(other_x + edge2_dx)

                        if has_opposite1 && has_opposite2 {
                            total += 1
                        }
                    }
                }
            }
        }

        return total / 4
    }

    static func main() {
        do {
            let input = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            print(solve(input))
            print(solve2(input))
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
