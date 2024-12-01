import day_1/main.{solve}
import gleeunit/should
import simplifile

pub fn day1_small_test() {
  let assert Ok(input) = simplifile.read("./test/day_1/small.in.txt")
  let assert Ok(output) = simplifile.read("./test/day_1/small.out.txt")

  solve(input)
  |> should.equal(output)
}
