import day_2/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_2_test() {
  let assert Ok(input) = simplifile.read("./test/day_2/in.txt")

  solve_part_1(input)
  |> should.equal(2)

  solve_part_2(input)
  |> should.equal(4)
}
