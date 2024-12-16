import gleam/int
import gleam/io
import gleam/list
import gleam/regexp
import gleam/string

pub fn main() {
  io.println("Hello from aoc_2024!")
}

pub fn get_lines(input) {
  string.split(input, "\n")
  |> list.map(string.trim)
  |> list.filter(fn(line) { string.length(line) > 0 })
}

pub fn get_parts(line) {
  string.trim(line)
  |> string.split(" ")
  |> list.filter(fn(part) { string.length(string.trim(part)) > 0 })
}

pub fn get_number_parts(line) {
  let assert Ok(regex) = regexp.from_string("([^0-9\\-.])+")
  regexp.split(regex, line)
  |> list.filter_map(int.parse)
}

pub fn get_float_parts(line) {
  let assert Ok(regex) = regexp.from_string("([^0-9\\-.])+")
  regexp.split(regex, line)
  |> list.filter_map(int.parse)
  |> list.map(int.to_float)
}
