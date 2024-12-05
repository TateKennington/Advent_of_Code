import day_5/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_5_test() {
  let assert Ok(input) = simplifile.read("./test/day_5/in.txt")

  solve_part_1(input)
  |> should.equal(143)

  solve_part_2(input)
  |> should.equal(123)
}
