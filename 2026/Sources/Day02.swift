import Foundation
import Shared

struct Day02: AdventDay {
  private let waypoints = "roygbv"

  var data: String

  func part1() throws -> Int {
    solve(program: Array(data))
  }

  private func solve(program: [Character]) -> Int {
    var position = waypoints.startIndex
    var distance = 0

    program.forEach { instruction in
      let target = waypoints.firstIndex(of: instruction)!
      distance += calculateDistance(from: position, to: target)
      position = target
    }

    return distance
  }

  private func calculateDistance(
    from position: String.Index,
    to target: String.Index
  ) -> Int {
    return if position == target {
      waypoints.count
    } else {
      (waypoints.distance(from: position, to: target) + waypoints.count) % waypoints.count
    }
  }

  func part2() throws -> Int {
    solve(
      program: data.sorted { sortKey($0) < sortKey($1) }
    )
  }

  private func sortKey(_ waypoint: Character) -> Int {
    let index = waypoints.distance(
      from: waypoints.startIndex,
      to: waypoints.firstIndex(of: waypoint)!
    )

    return (waypoints.count - index) % waypoints.count
  }
}
