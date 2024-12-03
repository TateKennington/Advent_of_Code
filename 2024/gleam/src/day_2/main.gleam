import aoc_2024
import gleam/int
import gleam/io
import gleam/list
import simplifile

pub fn solve_part_1(input: String) -> Int {
  aoc_2024.get_lines(input)
  |> list.map(fn(line) {
    aoc_2024.get_number_parts(line)
    |> list.window(2)
    |> list.map(fn(pair) {
      let assert Ok(x) = list.first(pair)
      let assert Ok(y) = list.last(pair)
      y - x
    })
  })
  |> list.count(fn(diffs) {
    list.all(diffs, fn(x) {
      int.absolute_value(x) >= 1 && int.absolute_value(x) <= 3
    })
    && { list.all(diffs, fn(x) { x > 0 }) || list.all(diffs, fn(x) { x < 0 }) }
  })
}

pub fn solve_part_2(input: String) -> Int {
  aoc_2024.get_lines(input)
  |> list.map(fn(line) {
    let numbers = aoc_2024.get_number_parts(line)
    let combinations = list.combinations(numbers, list.length(numbers) - 1)
    [numbers, ..combinations]
    |> list.map(fn(combination) {
      list.window(combination, 2)
      |> list.map(fn(pair) {
        let assert Ok(x) = list.first(pair)
        let assert Ok(y) = list.last(pair)
        y - x
      })
    })
  })
  |> list.count(fn(combinations) {
    list.any(combinations, fn(diffs) {
      list.all(diffs, fn(x) {
        int.absolute_value(x) >= 1 && int.absolute_value(x) <= 3
      })
      && {
        list.all(diffs, fn(x) { x > 0 }) || list.all(diffs, fn(x) { x < 0 })
      }
    })
  })
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_2/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
