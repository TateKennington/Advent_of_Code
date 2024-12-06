import aoc_2024
import gleam/bool
import gleam/int
import gleam/io
import gleam/list
import gleam/set
import gleam/string
import simplifile

fn process_input(input: String) {
  let lines = aoc_2024.get_lines(input)
  use acc, line, row <- list.index_fold(lines, #(set.new(), #(0, 0), #(0, 0)))
  use acc, char, col <- list.index_fold(string.split(line, ""), acc)
  let #(grid, start, #(max_rows, max_cols)) = acc
  let dimensions = #(int.max(row, max_rows), int.max(col, max_cols))
  let coord = #(row, col)
  case char {
    "#" -> #(set.insert(grid, coord), start, dimensions)
    "^" -> #(grid, coord, dimensions)
    _ -> #(grid, start, dimensions)
  }
}

fn walk(grid, pos, dimensions, dir, seen) {
  let #(row, col) = pos
  let #(max_rows, max_cols) = dimensions
  let out_of_bounds = row < 0 || row > max_rows || col < 0 || col > max_cols
  use <- bool.guard(out_of_bounds, seen)

  let seen = set.insert(seen, pos)
  let #(row_offset, col_offset) = dir
  let candidate = #(row + row_offset, col + col_offset)
  let #(next_pos, next_dir) = case set.contains(grid, candidate) {
    False -> #(candidate, dir)
    True -> #(pos, #(col_offset, -row_offset))
  }
  walk(grid, next_pos, dimensions, next_dir, seen)
}

fn contains_cycle(grid, pos, dimensions, dir, seen) {
  let #(row, col) = pos
  let #(max_rows, max_cols) = dimensions
  let out_of_bounds = row < 0 || row > max_rows || col < 0 || col > max_cols
  use <- bool.guard(out_of_bounds, False)

  let #(row_offset, col_offset) = dir
  let key = #(row, col, row_offset, col_offset)
  use <- bool.guard(set.contains(seen, key), True)

  let seen = set.insert(seen, key)
  let candidate = #(row + row_offset, col + col_offset)
  let #(next_pos, next_dir) = case set.contains(grid, candidate) {
    False -> #(candidate, dir)
    True -> #(pos, #(col_offset, -row_offset))
  }
  contains_cycle(grid, next_pos, dimensions, next_dir, seen)
}

pub fn solve_part_1(input: String) -> Int {
  let #(grid, start, dimensions) = process_input(input)
  walk(grid, start, dimensions, #(-1, 0), set.new())
  |> set.size()
}

pub fn solve_part_2(input: String) -> Int {
  let #(grid, start, dimensions) = process_input(input)
  let candidates = walk(grid, start, dimensions, #(-1, 0), set.new())
  set.to_list(candidates)
  |> list.count(fn(candidate) {
    let grid = set.insert(grid, candidate)
    contains_cycle(grid, start, dimensions, #(-1, 0), set.new())
  })
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_6/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
