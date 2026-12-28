import strutils
import std/[algorithm, sequtils, strformat, tables]

proc day_00(day_file: string): (int, int) =
  echo "Das ist mir wurst..."
  return (0,0)

proc day_01(day_file: string): (int, int) =
  let items = day_file.strip().splitLines().map(parseInt)
  var counts = items.toCountTable()
  counts.sort()
  let count_pairs = counts.pairs().toSeq()
  return (count_pairs[0][0] * count_pairs[1][0] * count_pairs[2][0], count_pairs[^1][0] * count_pairs[^2][0] * count_pairs[^3][0])

proc day_02(day_file: string): (int, int) =
  proc drive_road(commands: string): int =
    let the_road = "roygbv"
    for command in commands:
      result += 1
      while the_road[result mod 6] != command:
        result += 1

  proc sorted_commands(day_file: string): string =
    result = day_file.strip()
    let order = "rvbgyo"
    result.sort do (x, y: char) -> int:
      cmp(order.find(x), order.find(y))

  return (drive_road(day_file.strip()), drive_road(sorted_commands(day_file.strip())))

proc day_03(day_file: string): (int, int) =
  result = (0,0)
  let lines = day_file.strip().splitLines()
  let dimensions = lines.len()
  for line_idx, line in lines:
    for letter_idx, letter in line:
      if letter == '#':
        for add_idx, next_letter in line[(letter_idx + 1) ..< dimensions]:
          let next_idx = add_idx + 1 + letter_idx
          let distance = next_idx - letter_idx
          if next_letter == '#' and line_idx + distance < dimensions and
            lines[line_idx + distance][letter_idx] == '#' and
            lines[line_idx + distance][next_idx] == '#':
            result[0] += 1

proc day_04(day_file: string): (int, int) = return (0,0)

proc day_05(day_file: string): (int, int) = return (0,0)

proc day_06(day_file: string): (int, int) = return (0,0)

proc day_07(day_file: string): (int, int) = return (0,0)

proc day_08(day_file: string): (int, int) = return (0,0)

proc day_09(day_file: string): (int, int) = return (0,0)

proc day_10(day_file: string): (int, int) = return (0,0)

proc day_11(day_file: string): (int, int) = return (0,0)

proc day_12(day_file: string): (int, int) = return (0,0)

type DayProc = proc(day_file: string): (int, int) {.nimcall.}

var day_menu: array[13, DayProc] = [
  day_00,
  day_01,
  day_02,
  day_03,
  day_04,
  day_05,
  day_06,
  day_07,
  day_08,
  day_09,
  day_10,
  day_11,
  day_12
]

proc main() =
  echo "___________________________"
  echo "Please select a day to run:"
  for idx, _ in day_menu:
    echo fmt"{idx} - Day {idx:02}"
  let day = readLine(stdin).parseInt()
  let day_file = readFile(fmt"inputs/day{day:02}.txt")

  let (part1, part2) = day_menu[day](day_file)

  echo fmt"Day {day}, part 1 answer: {part1}"
  echo fmt"Day {day}, part 2 answer: {part2}"

main()
