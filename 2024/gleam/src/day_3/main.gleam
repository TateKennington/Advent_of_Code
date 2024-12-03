import gleam/bool
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/regexp
import simplifile

pub fn solve_part_1(input: String) -> Int {
  let assert Ok(regex) = regexp.from_string("mul\\((\\d*),(\\d*)\\)")
  regexp.scan(regex, input)
  |> list.map(fn(match) {
    let assert [option.Some(x), option.Some(y)] =
      match.submatches
      |> list.map(fn(submatch) {
        use str <- option.map(submatch)
        let assert Ok(val) = int.parse(str)
        val
      })
    x * y
  })
  |> int.sum
}

pub fn solve_part_2(input: String) -> Int {
  let assert Ok(regex) =
    regexp.from_string("mul\\((\\d*),(\\d*)\\)|do\\(\\)|don't\\(\\)")
  let matches = regexp.scan(regex, input)
  let #(res, _) = {
    use acc, match <- list.fold(matches, #(0, True))
    let #(res, doing) = acc

    use <- bool.guard(match.content == "do()", #(res, True))
    use <- bool.guard(match.content == "don't()" || !doing, #(res, False))

    let assert [option.Some(x), option.Some(y)] =
      list.map(match.submatches, fn(submatch) {
        use str <- option.map(submatch)
        let assert Ok(val) = int.parse(str)
        val
      })

    #(res + x * y, True)
  }
  res
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_3/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
