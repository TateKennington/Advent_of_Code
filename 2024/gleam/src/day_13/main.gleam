import aoc_2024
import gleam/float
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

fn process_input(input) {
  string.split(input, "\n\n")
  |> list.map(fn(block) {
    let assert [[x1, y1], [x2, y2], [x, y]] =
      string.split(block, "\n") |> list.map(aoc_2024.get_float_parts)
    #(#(x1, y1), #(x2, y2), #(x, y))
  })
}

fn find_tokens(problem) {
  let #(#(x1, y1), #(x2, y2), #(x, y)) = problem
  let b = { y -. y1 *. x /. x1 } /. { y2 -. y1 *. x2 /. x1 }
  let a = { x -. x2 *. b } /. x1
  case
    float.round(x)
    == float.round(a) * float.round(x1) + float.round(b) * float.round(x2)
    && float.round(y)
    == float.round(a) * float.round(y1) + float.round(b) * float.round(y2)
  {
    True -> Ok(3 * float.round(a) + float.round(b))
    False -> Error(Nil)
  }
}

pub fn solve_part_1(input: String) -> Int {
  process_input(input)
  |> list.filter_map(fn(problem) { find_tokens(problem) })
  |> int.sum
}

pub fn solve_part_2(input: String) -> Int {
  process_input(input)
  |> list.filter_map(fn(problem) {
    let #(a, b, #(x, y)) = problem
    find_tokens(
      #(a, b, #(10_000_000_000_000.0 +. x, 10_000_000_000_000.0 +. y)),
    )
  })
  |> int.sum
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_13/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
