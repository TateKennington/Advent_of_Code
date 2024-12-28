import day_17/main.{solve_part_1}
import gleeunit/should
import simplifile

pub fn day_17_test() {
  let assert Ok(input) = simplifile.read("./test/day_17/in.txt")

  solve_part_1(input)
  |> should.equal("4,6,3,5,6,3,5,2,1,0")
}
