import aoc_2024
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/result
import simplifile

pub fn parse_lists(input) {
  aoc_2024.get_lines(input)
  |> list.fold(#([], []), fn(acc, line) {
    let #(left, right) = acc
    let parts = aoc_2024.get_number_parts(line)
    let assert Ok(x) = list.first(parts)
    let assert Ok(y) = list.last(parts)
    #([x, ..left], [y, ..right])
  })
}

pub fn solve_part_1(input: String) -> Int {
  let #(left, right) = parse_lists(input)

  list.map2(
    list.sort(left, by: int.compare),
    list.sort(right, by: int.compare),
    fn(x, y) { int.absolute_value(x - y) },
  )
  |> int.sum
}

pub fn solve_part_2(input: String) -> Int {
  let #(left, right) = parse_lists(input)
  let freqs =
    list.fold(right, dict.new(), fn(acc, x) {
      dict.upsert(acc, x, fn(val) {
        case val {
          option.None -> 1
          option.Some(y) -> y + 1
        }
      })
    })

  list.map(left, fn(x) { x * result.unwrap(dict.get(freqs, x), 0) })
  |> int.sum
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_1/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
