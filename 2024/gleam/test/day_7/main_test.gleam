import day_7/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_7_test() {
  let assert Ok(input) = simplifile.read("./test/day_7/in.txt")

  solve_part_1(input)
  |> should.equal(3749)

  solve_part_2(input)
  |> should.equal(11_387)
}
