import Foundation

@main
struct Day4 {
    static func shortest_sequence(_ barcodeString: String) -> Int {
        let barcode = Array<Character>(barcodeString)

        var possiblities = Set<Int>(1...barcode.count)

        for (i, color) in barcode.enumerated() {
            if color == "?" {
                continue
            }

            var possiblities_for_color: Set<Int> = []

            for candidate in possiblities {
                var valid = true
                var pos = i + candidate
                while pos < barcode.count {
                    if !Set([color, "?"]).contains(barcode[pos]) {
                        valid = false
                        break;
                    }
                    pos += candidate
                }

                if valid {
                    possiblities_for_color.insert(candidate)
                }
            }

            possiblities = possiblities.intersection(possiblities_for_color)
        }

        return possiblities.min() ?? 1
    }

    static func solve(_ input: [String]) -> Int {
        var total = 0
        for barcode in input {
            total += shortest_sequence(barcode)
        }
        return total
    }

    static func main() {
        do {
            let input = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            let lines: [String] = input.split(separator: "\n").map({String($0)})
            print("Solution1: \(solve(lines))")
            print("Solution2: \(solve([lines.reduce("", {$0 + $1})]))")
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
