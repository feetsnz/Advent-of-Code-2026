import Foundation

func readInput(for day: String) -> [String] {
    guard let input = try? String(contentsOfFile: "day\(day).txt", encoding: .utf8) .components(separatedBy: .newlines) else {
        print("Unable to read file. Exiting…")
        exit(1)
    }
    return input
}


// MARK: - Day 1
func dayOne() {
    func multiply(_ ids: ArraySlice<[Int: Int].Element>) -> Int {
        ids.reduce(1) { $0 * $1.key }
    }
    
    // PART ONE: find the three most common IDs
    
    let ids = readInput(for: "01")
        .compactMap { Int($0) }
        .reduce(into: [Int: Int]()) {
            $0[$1] = ($0[$1] ?? 0) + 1
        }
        .sorted { $0.value > $1.value }
    
    let mostCommon = ids.prefix(3)
    print(multiply(mostCommon))
    
    // PART TWO: find the three least common IDs
    
    let leastCommon = ids.suffix(3)
    print(multiply(leastCommon))
}
dayOne()

// MARK: - Day 2
