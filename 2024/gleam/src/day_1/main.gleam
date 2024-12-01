import gleam/io
import simplifile

pub fn solve(input: String) -> String {
  io.println("Day 1: " <> input)
  ""
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_1/in.txt")

  solve(input)
}
