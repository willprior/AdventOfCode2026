import Foundation

@main
struct Day6 {

    static func parseNode(_ line: String) -> (Int, [Int]) {
        let sep = line.firstIndex(where: {$0 == "-"})!
        let node = Int(line.prefix(upTo:sep))!
        let links = line.suffix(from:sep).dropFirst().split(separator:",").map({Int($0)!})
        return (node, links)
    }

    static func parseInput(_ input: String) -> [Int:Set<Int>] {

        var allNodes: [Int:Set<Int>] = [:]

        for (node, edges) in input.split(separator: "\n").map({parseNode(String($0))}) {
            if let entry = allNodes[node] {
                allNodes[node] = entry.union(edges)
            } else {
                allNodes[node] = Set<Int>(edges)
            }

            for destNode in edges {
                if let entry = allNodes[destNode] {
                    allNodes[destNode] = entry.union([node])
                } else {
                    allNodes[destNode] = Set<Int>([node])
                }   
            }
        }

        return allNodes    
    }

    static func buildFirstRow(_ nodes: [Int: Set<Int>]) -> [Int] {
        let corner = nodes.first(where: {$1.count == 2})!
        let nextOnEdge = corner.1.first!

        var row = [corner.0, nextOnEdge]

        while nodes[row.last!]!.count > 2 {
            let lastTwo = Array(row.suffix(2))
            let prev = lastTwo[0]
            let last = lastTwo[1]
            let next = nodes[last]!.first(where: {$0 != prev && nodes[$0]!.count < 4})!
            row.append(next)
        }

        return row
    }

    static func buildSecondRow(previousRow: [Int], nodes: [Int: Set<Int>]) -> [Int] {
        var row = [nodes[previousRow[0]]!.first(where: {$0 != previousRow[1] && nodes[$0]!.count < 4})!]

        for index in 1..<previousRow.count {
            let nextOnRow = nodes[previousRow[index]]!.first(where: {$0 != previousRow[index - 1] && nodes[row[index - 1]]!.contains($0)})!
            row.append(nextOnRow)
        }

        return row
    }

    static func firstOfNextRow(previousRow: [Int], firstOfRowBeforePrevious: Int, nodes: [Int: Set<Int>]) -> Int? {
        return nodes[previousRow[0]]!.first(where: {$0 != previousRow[1] && $0 != firstOfRowBeforePrevious && nodes[$0]!.count < 4})
    }
    
    static func buildNextRow(previousRow: [Int], first: Int, nodes: [Int: Set<Int>]) -> [Int] {
        var row = [first]
        for index in 1..<previousRow.count {
            let nextOnRow = nodes[previousRow[index]]!.first(where: {$0 != previousRow[index - 1] && nodes[row[index - 1]]!.contains($0)})!
            row.append(nextOnRow)
        }

        return row
    }

    static func findCentreNode(_ nodes: [Int: Set<Int>]) -> Int {
        let firstRow = buildFirstRow(nodes)
        let centreIndex: Int = firstRow.count / 2

        var firstOfRowBefore = firstRow.first!
        var row = buildSecondRow(previousRow: firstRow, nodes: nodes)
        var rowIndex = 1

        while rowIndex < centreIndex {
            let tmp = row.first! 
            row = buildNextRow(
                        previousRow: row,
                        first: firstOfNextRow(previousRow: row, firstOfRowBeforePrevious: firstOfRowBefore, nodes: nodes)!,
                        nodes: nodes) 
            firstOfRowBefore = tmp
            rowIndex = rowIndex + 1
        }

        return row[centreIndex]
    }

    static func main() {
        do {
            let input = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            let nodes = parseInput(input)
            print("Solution1: \(findCentreNode(nodes))")
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
