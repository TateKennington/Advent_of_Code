import aoc_2024
import gleam/bool
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/result
import gleam/string
import simplifile

fn process_input(input) {
  aoc_2024.get_lines(input)
  |> list.filter_map(fn(line) {
    case aoc_2024.get_number_parts(line) {
      [total, ..terms] -> Ok(#(total, terms))
      _ -> Error(Nil)
    }
  })
}

fn is_possible(total, current, rest) {
  use <- bool.guard(current > total, False)
  case rest {
    [] -> total == current
    [next, ..rest] -> {
      is_possible(total, current + next, rest)
      || is_possible(total, current * next, rest)
    }
  }
}

fn is_possible_cat(total, current, rest) {
  use <- bool.guard(current > total, False)
  case rest {
    [] -> total == current
    [next, ..rest] -> {
      is_possible_cat(total, current + next, rest)
      || is_possible_cat(total, current * next, rest)
      || {
        let assert Ok(cat) =
          string.append(int.to_string(current), int.to_string(next))
          |> int.parse
        is_possible_cat(total, cat, rest)
      }
    }
  }
}

pub fn solve_part_1(input: String) -> Int {
  process_input(input)
  |> list.filter(fn(problem) {
    let #(total, nums) = problem
    case nums {
      [first, ..rest] -> is_possible(total, first, rest)
      _ -> False
    }
  })
  |> list.map(fn(problem) {
    let #(total, _) = problem
    total
  })
  |> int.sum()
}

pub fn solve_part_2(input: String) -> Int {
  process_input(input)
  |> list.filter(fn(problem) {
    let #(total, nums) = problem
    case nums {
      [first, ..rest] -> is_possible_cat(total, first, rest)
      _ -> False
    }
  })
  |> list.map(fn(problem) {
    let #(total, _) = problem
    total
  })
  |> int.sum()
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_7/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
