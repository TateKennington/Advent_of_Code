import day_4/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_4_test() {
  let assert Ok(input) = simplifile.read("./test/day_4/in.txt")

  solve_part_1(input)
  |> should.equal(18)

  solve_part_2(input)
  |> should.equal(9)
}
