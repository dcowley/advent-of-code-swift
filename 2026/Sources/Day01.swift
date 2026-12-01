import Foundation
import Shared

struct Day01: AdventDay {
  var data: String

  private var ids: [Int] {
    data.split(separator: "\n")
      .compactMap { Int($0) }
  }

  private var counts: [Int: Int] {
    ids.reduce(into: [:]) { counts, id in
      counts[id, default: 0] += 1
    }
  }

  func part1() throws -> Int {
    counts
      .max(count: 3, sortedBy: { $0.value < $1.value })
      .reduce(1) { $0 * $1.key }
  }

  func part2() throws -> Int {
    counts
      .min(count: 3, sortedBy: { $0.value < $1.value })
      .reduce(1) { $0 * $1.key }
  }
}
