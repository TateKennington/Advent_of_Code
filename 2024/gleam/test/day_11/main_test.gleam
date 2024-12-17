import day_11/main.{solve_part_1}
import gleeunit/should
import simplifile

pub fn day_11_test() {
  let assert Ok(input) = simplifile.read("./test/day_11/in.txt")

  solve_part_1(input)
  |> should.equal(55_312)
}
