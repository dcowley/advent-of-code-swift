---
name: scaffold-day
description: Scaffold an Advent of Code day in this Swift repository without solving it. Use whenever the user asks to prepare, scaffold, set up, or start an AoC day, including phrases like "prepare this repo for day 3", "scaffold the next puzzle", "set up tomorrow's Advent of Code", or "start day 5 of 2026". This skill creates the input file, solution stub, example tests, and registration only; it must not implement or hint at the puzzle solution.
---

# Scaffold an Advent of Code Day

The goal is to leave the repository ready for the user to solve the puzzle themselves.

## Automation compliance

The bundled fetcher follows the [r/adventofcode automation guidelines](https://www.reddit.com/r/adventofcode/wiki/faqs/automation/):

- Inputs are cached after the first download. `--force` refreshes one manually.
- Puzzle text is cached for five minutes, so reruns do not repeat requests. `--refresh-puzzle` forces a fresh copy, for example after part 2 unlocks.
- Requests are throttled per request type to at most one every two minutes. If the fetcher reports a throttle, wait the stated time; do not bypass it.
- The `User-Agent` is built from the `origin` remote URL and `git config user.email`.
- The fetcher never submits answers.

Do not call the fetcher in a loop or on a schedule.

## Guardrails

- **Do not solve the puzzle.** Create only stubs and tests. Do not add parsing, helpers, formulas, algorithms, comments describing the approach, or hints.
- **Do not invent tests.** Add only examples with concrete inputs and expected results printed in the puzzle. If an example has no concrete expected value, skip it.
- **Do not overwrite user work.** If the target solution, test, or input already exists, stop and ask before changing it.
- **Do not manage git branches or commit/push.** Work on whatever branch is currently checked out; never create, switch, or delete branches.
- **Stop and ask** if the target year package is missing, since that would invent project structure.

## 1. Work out the target year and day

Use the year and day the user gives when both are explicit.

If the user gives only a day, use the latest year directory in the repository. A year directory is a four-digit directory containing `Package.swift`.

If the user says "next puzzle", "next day", or similar:

1. Use the latest year directory.
2. Find the highest-numbered `DayNN.swift` in that year's `Sources`.
3. Add one. If there are no days yet, start at day 1.
4. If the result is past day 25, ask the user which year and day they mean.

Validate that the day is between 1 and 25. If the target package does not exist, ask before creating it.

## 2. Check for existing files

Use zero-padded day numbers: `Day02.swift`, `Day02Tests.swift`.

Check that `<year>/Sources/DayNN.swift` and `<year>/Tests/DayNNTests.swift` do not already exist. If either does, stop and ask.

## 3. Fetch the puzzle and input

Run the bundled fetcher from the repository root:

```bash
python3 .agents/skills/scaffold-day/scripts/fetch_puzzle.py <year> <day>
```

It prints the puzzle title, whether part 2 is unlocked, the path to the cached plain-text puzzle, and the input path. It writes the input to:

```text
<year>/Sources/Data/Day<NN>.txt
```

The input is gitignored (`Day*.txt`), so leave it untracked.

If the script reports that the session cookie is missing or expired, ask the user to refresh `.secrets/aoc-session-cookie`. Do not attempt another authentication route or ask for the cookie in chat.

The script stops before making a request if it cannot infer the repository URL from the `origin` remote or the email address from `git config user.email`. Ask the user to configure them; do not hard-code either value.

If the input file already exists, the script preserves it unless `--force` is passed. Do not pass `--force` without the user asking.

If part 2 was locked on a previous run and has since unlocked, rerun with `--refresh-puzzle` after the throttle window to get the current puzzle page.

## 4. Read the puzzle text

Read the plain-text file printed by the fetcher. Extract:

- The puzzle title.
- Every part 1 example with a concrete input and expected answer.
- Whether part 2 is unlocked, and if so, every part 2 example with a concrete input and expected answer.

Do not work out the solution while reading. The examples are test data, not implementation guidance.

## 5. Create the solution stub

Create `<year>/Sources/Day<NN>.swift`, using the two-space indentation from `.editorconfig`:

```swift
import Foundation
import Shared

struct Day<NN>: AdventDay {
  var data: String

  func part1() throws -> Int {
    -1
  }
}
```

Leave only `part1`, as the repository's initial stubs do: `AdventDay` provides a default `part2()` that throws `PartUnimplemented`. If part 2 is unlocked, add a `part2()` returning `-1` in the same style. Do not add parsing, helpers, constants, or sample logic.

If the puzzle's answers are not `Int`, ask the user before choosing an `Answer` type.

## 6. Register the day

In `<year>/Sources/AdventOfCode.swift`, append `Day<NN>(),` to the `allChallenges` array after the highest existing entry. Change nothing else.

## 7. Create the tests

Create `<year>/Tests/Day<NN>Tests.swift` using Swift Testing, matching existing days:

```swift
import Testing

@testable import AoC<year>

struct Day<NN>Tests {
  private let testData = """
  <example input exactly as published>
  """

  @Test func testPart1() throws {
    #expect(try Day<NN>(data: testData).part1() == <expected>)
  }
}
```

Add one test per unlocked part. If parts use different example inputs, use a separate constant per part (for example `testData1`, `testData2`). Keep inputs exactly as published, indented to match the `"""` delimiters.

If part 2 is locked, do not add `testPart2`. If no concrete example is available, leave `testData` empty and expect `Int.max`, as the repository's initial stubs do, and mention it in the report. Do not guess.

## 8. Verify the scaffold

Build without expecting the tests to pass:

```bash
swift build --build-tests --package-path <year>
```

The tests are expected to fail until the user implements the stubs. If the build fails, fix the scaffold before reporting.

## 9. Report back

State:

- The files created and edited.
- The puzzle title.
- Which parts have tests, and whether part 2 is still locked.
- That the tests intentionally fail until the user implements the stubs.
- That the changes are uncommitted and no branch was created or changed.

Do not include solution ideas, formulas, or an implementation plan.
