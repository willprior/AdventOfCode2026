
import Foundation

@main
struct Day2 {

    static func computeDistanceTable(forWaypointOrder waypointOrder: String) -> [Character:[Character:Int]] {
        var positions: [Character:Int] = [:]
        var distances: [Character:[Character:Int]] = [:]
        for (index, color) in waypointOrder.enumerated() {
            positions[color] = index
        }

        for (color, pos) in positions {
            var toOthers: [Character:Int] = [:]

            for other in waypointOrder {
                let otherPos = positions[other]!    
                toOthers[other] = otherPos <= pos ? (waypointOrder.count - (pos - otherPos)): otherPos - pos 
            }
            
            distances[color] = toOthers;
        }

        return distances
    }

    static func solve(_ input: String, waypointOrder: String) -> Int {
        let distances = computeDistanceTable(forWaypointOrder: waypointOrder)
        var at = waypointOrder[waypointOrder.startIndex]
        var travelled = 0
        for instruction in input {
            travelled += distances[at]![instruction]!
            at = instruction
        }
        return travelled
    }

    static func solve2(_ input: String, waypointOrder: String) -> Int {
        var instructionCounts: [Character: Int] = [:]
        
        for instruction in input {
            instructionCounts[instruction] = (instructionCounts[instruction] ?? 0) + 1
        }

        let distances = computeDistanceTable(forWaypointOrder: waypointOrder)

        var totalDistance = 0

        var at : Character = waypointOrder[waypointOrder.startIndex]
        while instructionCounts.count > 0 {
            let distancesFromCurrent: [Character: Int] = distances[at]!
            let validOthers: [Character: Int] = distancesFromCurrent .filter {(k, v) -> Bool in instructionCounts[k] .map {v -> Bool in true} ?? false} 
            let furthest: (Character, Int) = validOthers.max(by:{$0.1 < $1.1})!

            totalDistance += furthest.1 + (instructionCounts[furthest.0]! - 1) * waypointOrder.count
            at = furthest.0
            instructionCounts.removeValue(forKey: at)
        }

        return totalDistance
    }

    static func main() {
        do {
            let inputRaw = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            let input = inputRaw.trimmingCharacters(in: .whitespacesAndNewlines)
            print(solve(input, waypointOrder:"roygbv"))
            print(solve2(input, waypointOrder:"roygbv"))
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
