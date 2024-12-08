import aoc_2024
import gleam/bool
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/result
import gleam/set
import gleam/string
import simplifile

pub fn solve_part_1(input: String) -> Int {
  let lines = aoc_2024.get_lines(input)
  let assert Ok(first) = list.first(lines)
  let max_rows = list.length(lines)
  let max_cols = list.length(string.split(first, ""))
  let freq =
    list.index_fold(lines, dict.new(), fn(acc, line, row) {
      list.index_fold(string.split(line, ""), acc, fn(acc, char, col) {
        let coord = #(row, col)
        case char {
          "." -> acc
          _ ->
            dict.upsert(acc, char, fn(val) {
              case val {
                option.None -> [coord]
                option.Some(arr) -> [coord, ..arr]
              }
            })
        }
      })
    })
  dict.values(freq)
  |> list.fold(set.new(), fn(acc, coords) {
    list.combination_pairs(coords)
    |> list.fold(acc, fn(acc, pair) {
      let #(#(sx, sy), #(ex, ey)) = pair
      let dx = ex - sx
      let dy = ey - sy
      let one = #(ex + dx, ey + dy)
      let one_in_bounds =
        ex + dx >= 0 && ex + dx < max_rows && ey + dy >= 0 && ey + dy < max_cols
      let two = #(sx - dx, sy - dy)
      let two_in_bounds =
        sx - dx >= 0 && sx - dx < max_rows && sy - dy >= 0 && sy - dy < max_cols

      let acc = case one_in_bounds {
        True -> set.insert(acc, one)
        False -> acc
      }

      let acc = case two_in_bounds {
        True -> set.insert(acc, two)
        False -> acc
      }

      acc
    })
  })
  |> set.size()
}

fn get_antinodes(res, max_rows, max_cols, sx, sy, dx, dy, curr, step) {
  let x = sx + curr * dx
  let y = sy + curr * dy
  let in_bounds = x >= 0 && x < max_rows && y >= 0 && y < max_cols

  case in_bounds {
    False -> res
    True ->
      set.insert(res, #(x, y))
      |> get_antinodes(max_rows, max_cols, sx, sy, dx, dy, curr + step, step)
  }
}

pub fn solve_part_2(input: String) -> Int {
  let lines = aoc_2024.get_lines(input)
  let assert Ok(first) = list.first(lines)
  let max_rows = list.length(lines)
  let max_cols = list.length(string.split(first, ""))
  let freq =
    list.index_fold(lines, dict.new(), fn(acc, line, row) {
      list.index_fold(string.split(line, ""), acc, fn(acc, char, col) {
        let coord = #(row, col)
        case char {
          "." -> acc
          _ ->
            dict.upsert(acc, char, fn(val) {
              case val {
                option.None -> [coord]
                option.Some(arr) -> [coord, ..arr]
              }
            })
        }
      })
    })
  dict.values(freq)
  |> list.fold(set.new(), fn(acc, coords) {
    list.combination_pairs(coords)
    |> list.fold(acc, fn(acc, pair) {
      let #(#(sx, sy), #(ex, ey)) = pair
      let dx = ex - sx
      let dy = ey - sy

      acc
      |> get_antinodes(max_rows, max_cols, sx, sy, dx, dy, -1, -1)
      |> get_antinodes(max_rows, max_cols, sx, sy, dx, dy, 0, 1)
    })
  })
  |> set.size()
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_8/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
