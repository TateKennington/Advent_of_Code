import aoc_2024
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

fn process_input(input) {
  let lines = aoc_2024.get_lines(input)
  let assert [[a], [b], [c], original] =
    list.map(lines, aoc_2024.get_number_parts)
  let program =
    list.index_fold(original, dict.new(), fn(acc, instruction, index) {
      dict.insert(acc, index, instruction)
    })
  #(a, b, c, program, original)
}

fn execute(a, b, c, program, i, output) {
  case dict.get(program, i) {
    Error(_) -> output
    Ok(opcode) -> {
      let assert Ok(operand) = dict.get(program, i + 1)
      let combo_operand = case operand {
        4 -> a
        5 -> b
        6 -> c
        x if 0 <= x && x <= 3 -> x
        _ -> panic
      }
      case opcode {
        0 ->
          execute(
            int.bitwise_shift_right(a, combo_operand),
            b,
            c,
            program,
            i + 2,
            output,
          )
        1 ->
          execute(
            a,
            int.bitwise_exclusive_or(b, operand),
            c,
            program,
            i + 2,
            output,
          )
        2 -> execute(a, combo_operand % 8, c, program, i + 2, output)
        3 ->
          case a == 0 {
            True -> execute(a, b, c, program, i + 2, output)
            False -> execute(a, b, c, program, operand, output)
          }
        4 ->
          execute(a, int.bitwise_exclusive_or(b, c), c, program, i + 2, output)
        5 -> execute(a, b, c, program, i + 2, [combo_operand % 8, ..output])
        6 ->
          execute(
            a,
            int.bitwise_shift_right(a, combo_operand),
            c,
            program,
            i + 2,
            output,
          )
        7 ->
          execute(
            a,
            b,
            int.bitwise_shift_right(a, combo_operand),
            program,
            i + 2,
            output,
          )
        _ -> panic
      }
    }
  }
}

pub fn solve_part_1(input: String) -> String {
  let #(a, b, c, program, _) = process_input(input)
  let output = execute(a, b, c, program, 0, [])
  list.reverse(output)
  |> list.map(fn(x) { int.to_string(x) })
  |> string.join(",")
}

fn find_quine(a_values, original) {
  case original {
    [] ->
      case a_values {
        [a, ..] -> a
        _ -> panic
      }
    [curr, ..rest] -> {
      let new_a_values =
        list.fold(a_values, [], fn(a_values, a) {
          let a = int.bitwise_shift_left(a, 3)
          let new_a_values =
            list.range(0, 7)
            |> list.filter_map(fn(val) {
              let a = a + val
              let b = int.bitwise_exclusive_or(val, 5)
              let c = int.bitwise_shift_right(a, b)
              let b =
                int.bitwise_exclusive_or(b, 6)
                |> int.bitwise_exclusive_or(c)

              case curr == b % 8 {
                True -> Ok(a)
                False -> Error(Nil)
              }
            })

          list.append(a_values, new_a_values)
        })
      find_quine(new_a_values, rest)
    }
  }
}

pub fn solve_part_2(input: String) -> Int {
  let #(_, _, _, _, original) = process_input(input)
  find_quine([0], list.reverse(original))
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_17/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
