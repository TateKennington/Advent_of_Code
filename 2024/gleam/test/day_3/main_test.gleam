import day_3/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_3_test() {
  let assert Ok(input) = simplifile.read("./test/day_3/in.txt")

  solve_part_1(input)
  |> should.equal(161)

  solve_part_2(input)
  |> should.equal(48)
}
