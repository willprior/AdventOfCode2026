import Foundation

@main
struct Day1 {

    static func counts(_ input: [Int]) -> [Int:Int]
    {
        var counts: [Int: Int] = [:]
        for value in input {
            counts[value] = (counts[value] ?? 0) + 1
        }
        return counts
    }

    static func threeMostFrequent(_ input: [Int]) -> [Int]
    {
        return counts(input) .sorted {$0.1 > $1.1} .prefix(3) .map {$0.0}
    }

    static func threeLeastFrequent(_ input: [Int]) -> [Int]
    {
        return counts(input) .sorted {$0.1 < $1.1} .prefix(3) .map {$0.0}
    }

    static func solve(_ input: [Int]) -> Int
    {
        return threeMostFrequent(input) .reduce(1, {(a, b) -> Int in a * b})
    }

    static func solve2(_ input: [Int]) -> Int
    {
        return threeLeastFrequent(input) .reduce(1, {(a, b) -> Int in a * b})
    }

    static func main() {
        do {
            let input = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            let lines = input.split(separator: "\n")
            let numbers = lines.map({(s) -> Int in Int(s) ?? 0})
            print("Solution1: \(solve(numbers))")
            print("Solution2: \(solve2(numbers))")
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
