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

fn process_input(
  input: String,
  needle,
) -> #(dict.Dict(#(Int, Int), String), List(#(Int, Int))) {
  let lines = aoc_2024.get_lines(input)
  use acc, line, row <- list.index_fold(lines, #(dict.new(), []))
  use acc, char, col <- list.index_fold(string.split(line, ""), acc)
  let #(grid, queue) = acc
  let coord = #(row, col)
  case char == needle {
    True -> #(dict.insert(grid, coord, char), [coord, ..queue])
    False -> #(dict.insert(grid, coord, char), queue)
  }
}

fn bfs(grid, queue, char) {
  use <- bool.guard(option.is_none(char), set.size(queue))
  let assert option.Some(char) = char
  let next = {
    use acc, point <- set.fold(queue, set.new())
    let #(row, col) = point
    let candidates =
      list.flat_map([-1, 0, 1], fn(row_offset) {
        list.map([-1, 0, 1], fn(col_offset) {
          #(row + row_offset, col + col_offset)
        })
      })
      |> list.filter(fn(candidate) {
        dict.get(grid, candidate)
        |> result.map(fn(c) { c == char })
        |> result.unwrap(False)
      })
    set.union(acc, set.from_list(candidates))
  }
  let next_char = case char {
    "A" -> option.Some("M")
    "M" -> option.Some("X")
    _ -> option.None
  }
  bfs(grid, next, next_char)
}

fn check_offsets(grid, offset_fns) {
  list.fold(offset_fns, [], fn(acc, offset_fn) {
    let res =
      list.filter_map([1, 2, 3], fn(offset) {
        dict.get(grid, offset_fn(offset))
      })
      |> string.join("")
    [res, ..acc]
  })
  |> list.count(fn(check) { check == "MAS" })
}

fn check_point(grid: dict.Dict(#(Int, Int), String), point) {
  let #(row, col) = point
  check_offsets(grid, [
    fn(offset) { #(row + offset, col) },
    fn(offset) { #(row - offset, col) },
    fn(offset) { #(row, col + offset) },
    fn(offset) { #(row, col - offset) },
    fn(offset) { #(row + offset, col + offset) },
    fn(offset) { #(row - offset, col + offset) },
    fn(offset) { #(row + offset, col - offset) },
    fn(offset) { #(row - offset, col - offset) },
  ])
}

fn check_cross(grid, point) {
  let #(row, col) = point
  let a =
    [#(-1, -1), #(1, 1)]
    |> list.filter_map(fn(offset) {
      let #(row_offset, col_offset) = offset
      dict.get(grid, #(row + row_offset, col + col_offset))
    })

  let b =
    [#(-1, 1), #(1, -1)]
    |> list.filter_map(fn(offset) {
      let #(row_offset, col_offset) = offset
      dict.get(grid, #(row + row_offset, col + col_offset))
    })

  case a {
    ["M", "S"] | ["S", "M"] ->
      case b {
        ["M", "S"] | ["S", "M"] -> True
        _ -> False
      }
    _ -> False
  }
}

pub fn solve_part_1(input: String) -> Int {
  let #(grid, queue) = process_input(input, "X")
  list.map(queue, fn(point) { check_point(grid, point) })
  |> int.sum()
}

pub fn solve_part_2(input: String) -> Int {
  let #(grid, queue) = process_input(input, "A")
  list.count(queue, fn(point) { check_cross(grid, point) })
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_4/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
