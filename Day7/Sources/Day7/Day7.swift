import Foundation

enum Direction: Equatable {
    case Between(node1: String, node2: String)
    case At(x: Int, y: Int)
    case From(node: String, dx: Int, dy: Int)
}

@main
struct Day7 {
    static func parse_direction(_ line: String) -> (String, Direction) {
        let parts = line.split(separator:" ")
        let node = parts[0]
        switch parts[2] {
            case "at": 
                let coords = parts[3].split(separator:",").map({Int($0)})
                return (String(node), Direction.At(x: coords[0]!, y: coords[1]!))
            case "between":
                return (String(node), Direction.Between(node1: String(parts[3]), node2: String(parts[5])))
            default:
                let coords = parts[2].split(separator:",").map({Int($0)})
                return (String(node), Direction.From(node: String(parts[4]), dx: coords[0]!, dy: coords[1]!))
        }
    }

    static func parse_all_directions(_ input: String) -> [String: Direction] {
        var directions: [String: Direction] = [:]
        input.split(separator:"\n").map({parse_direction(String($0))}).forEach({(n, d) in 
            directions[n] = d
        })
        return directions
    }

    static func find(item: String, using directions: [String: Direction]) -> (Int, Int) {
        var stack: [(String, Direction)] = [(item, directions[item]!)]

        var found: [String: (Int, Int)] = [:]

        while stack.count > 0 {
            let (thisNode, direction) = stack.removeLast()
            print(thisNode, direction)
            switch direction {
                case .From(let node, let dx, let dy):
                    if let otherLocation = found[node] {
                        found[thisNode] = (otherLocation.0 + dx, otherLocation.1 + dy)
                    } else {
                        stack.append((thisNode, direction))
                        stack.append((node, directions[node]!)) 
                    }
                case .Between(let node1, let node2):
                    let otherLocation1 = found[node1]
                    let otherLocation2 = found[node2]
                
                    if let l1 = otherLocation1, let l2 = otherLocation2 {
                        found[thisNode] = ((l1.0 + l2.0) / 2, (l1.1 + l2.1) / 2) 
                    } else {
                        stack.append((thisNode, direction))
                    }

                    if otherLocation1 == nil {
                        stack.append((node1, directions[node1]!))
                    }
                    if otherLocation2 == nil {
                        stack.append((node2, directions[node2]!))
                    }
                case .At(let x, let y):
                    found[thisNode] = (x, y)
            }
        }

        return found[item]!
    }

    static func main() {
        do {
            let input = try String(contentsOfFile: CommandLine.arguments[1], encoding: .utf8)
            let directions = parse_all_directions(input)
            print("Solution1: \(find(item: "SHOVEL", using: directions))")
            //TODO: Solve infinte loop
            //print("Solution2: \(find(item: "X", using: directions))")
        } catch {
            print("Some sort of error \(error)")
        }
    }
}
