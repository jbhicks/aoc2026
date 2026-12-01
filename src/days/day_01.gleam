import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn run() {
  let input = load_input("inputs/day_01.txt")
  io.println("Day 01")
  io.println("Part 1: " <> int.to_string(part1(input)))
  io.println("Part 2: " <> int.to_string(part2(input)))
}

pub fn part1(input: String) -> Int {
  input
  |> parse_lines
  |> list.length
}

pub fn part2(input: String) -> Int {
  input
  |> parse_lines
  |> list.fold(0, fn(acc, line) { acc + string.length(line) })
}

fn parse_lines(input: String) -> List(String) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.filter(fn(line) { line != "" })
}

fn load_input(path: String) -> String {
  case simplifile.read(path) {
    Ok(contents) -> contents
    Error(_) -> {
      io.println("Warning: could not read " <> path <> ", using empty input.")
      ""
    }
  }
}
