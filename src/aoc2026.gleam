import argv
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import days/day_01

pub fn main() {
  case argv.load().arguments {
    [day] -> run_day(day)
    _ -> {
      io.println("Usage: gleam run -- <day>")
      io.println("Example: gleam run -- 1")
    }
  }
}

fn run_day(day: String) {
  case int.parse(string.trim(day)) {
    Ok(1) -> day_01.run()
    Ok(d) -> io.println("Day " <> int.to_string(d) <> " is not implemented yet.")
    Error(_) -> io.println("Expected a day number, got: " <> day)
  }
}
