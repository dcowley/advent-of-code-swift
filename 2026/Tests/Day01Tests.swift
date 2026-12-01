import Testing

@testable import AoC2026

struct Day01Tests {
  private let testData = """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  @Test func testPart1() throws {
    #expect(try Day01(data: testData).part1() == 186276)
  }

  @Test func testPart2() throws {
    #expect(try Day01(data: testData).part2() == 193050)
  }
}
