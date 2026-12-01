import gleeunit
import gleeunit/should
import days/day_01

pub fn main() {
  gleeunit.main()
}

pub fn day_01_part1_test() {
  "a\nbb\nccc\n"
  |> day_01.part1
  |> should.equal(3)
}

pub fn day_01_part2_test() {
  "a\nbb\nccc\n"
  |> day_01.part2
  |> should.equal(6)
}
