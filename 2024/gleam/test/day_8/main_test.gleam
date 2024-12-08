import day_8/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_8_test() {
  let assert Ok(input) = simplifile.read("./test/day_8/in.txt")

  solve_part_1(input)
  |> should.equal(14)

  solve_part_2(input)
  |> should.equal(34)
}
