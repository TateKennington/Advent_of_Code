import day_6/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_6_test() {
  let assert Ok(input) = simplifile.read("./test/day_6/in.txt")

  solve_part_1(input)
  |> should.equal(41)

  solve_part_2(input)
  |> should.equal(6)
}
