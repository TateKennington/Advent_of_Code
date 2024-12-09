import day_9/main.{solve_part_1, solve_part_2}
import gleeunit/should
import simplifile

pub fn day_9_test() {
  let assert Ok(input) = simplifile.read("./test/day_9/in.txt")

  solve_part_1(input)
  |> should.equal(1928)

  solve_part_2(input)
  |> should.equal(2858)
}
