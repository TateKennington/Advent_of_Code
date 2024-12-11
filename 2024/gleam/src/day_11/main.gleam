import aoc_2024
import gleam/bool
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import simplifile

fn process(stone, steps, cache) {
  use <- bool.guard(steps == 0, #(1, cache))

  let cache_key = #(stone, steps)
  let cache_val =
    dict.get(cache, cache_key) |> result.map(fn(res) { #(res, cache) })
  use <- result.lazy_unwrap(cache_val)

  let assert Ok(digits) = int.digits(stone, 10)
  let digit_count = list.length(digits)
  case stone, int.is_even(digit_count) {
    0, _ -> {
      let #(res, cache) = process(1, steps - 1, cache)
      #(res, dict.insert(cache, cache_key, res))
    }
    _, True -> {
      let assert Ok(left) = int.undigits(list.take(digits, digit_count / 2), 10)
      let assert Ok(right) =
        int.undigits(list.drop(digits, digit_count / 2), 10)
      let #(left_res, cache) = process(left, steps - 1, cache)
      let #(right_res, cache) = process(right, steps - 1, cache)
      let res = left_res + right_res
      #(res, dict.insert(cache, cache_key, res))
    }
    _, False -> {
      let #(res, cache) = process(stone * 2024, steps - 1, cache)
      #(res, dict.insert(cache, cache_key, res))
    }
  }
}

pub fn solve_part_1(input: String) -> Int {
  aoc_2024.get_number_parts(input)
  |> list.map(fn(stone) {
    let #(res, _) = process(stone, 25, dict.new())
    res
  })
  |> int.sum()
}

pub fn solve_part_2(input: String) -> Int {
  aoc_2024.get_number_parts(input)
  |> list.map(fn(stone) {
    let #(res, _) = process(stone, 75, dict.new())
    res
  })
  |> int.sum()
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_11/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
