import Testing

@testable import AoC2026

struct Day02Tests {
  @Test func testPart1() throws {
    #expect(try Day02(data: "obbvb").part1() == 16)
    #expect(try Day02(data: "roygbv").part1() == 11)
    #expect(try Day02(data: "vbgyor").part1() == 30)
    #expect(try Day02(data: "vvvvvv").part1() == 35)
  }

  @Test func testPart2() throws {
    #expect(try Day02(data: "rybryb").part2() == 32)
    #expect(try Day02(data: "vrvbvg").part2() == 33)
    #expect(try Day02(data: "groovyyoyo").part2() == 55)
    #expect(try Day02(data: "roygbvroygbvroygbv").part2() == 103)
  }
}
