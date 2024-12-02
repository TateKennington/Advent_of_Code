import day_1/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_1_test() {
  let assert Ok(input) = simplifile.read("./test/day_1/in.txt")

  solve_part_1(input)
  |> should.equal(11)

  solve_part_2(input)
  |> should.equal(31)
}
