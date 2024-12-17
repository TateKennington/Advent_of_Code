import day_13/main.{solve_part_1}
import gleeunit/should
import simplifile

pub fn day_13_test() {
  let assert Ok(input) = simplifile.read("./test/day_13/in.txt")

  solve_part_1(input)
  |> should.equal(480)
}
