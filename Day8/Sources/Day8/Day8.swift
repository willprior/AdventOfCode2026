import Foundation

@main
struct Day8 {

    static func unpack_password(_ seed: [Character], at: Int) -> Character {
        let determinant: Double = Double(1 - 8 * (seed.count - (at + 1)))
        let rounds: Int = determinant > 0 ? Int(ceil((-1.0 + sqrt(determinant)) / 2.0)) : 0
        if rounds > 0 {
            let base = seed.count + (rounds - 1) * (1 + (rounds - 1)) / 2
            let offset = (rounds - 1) - (at - base)
            return unpack_password(seed, at: rounds - 1 + offset)
        } else {
            return at < seed.count ? seed[at] : "."
        }
    }

    static func solve(seed: String, start: Int, length: Int) -> String {
        let seedArray: [Character] = Array(seed)
        var result: [Character] = []
        for i in (start - 1)..<((start - 1) + length) {
            result.append(unpack_password(seedArray, at: i))
        }

        return String(result)
    }

    static func main() {
        print("\(solve(seed: CommandLine.arguments[1], start: Int(CommandLine.arguments[2])!, length: Int(CommandLine.arguments[3])!))")
    }
}
