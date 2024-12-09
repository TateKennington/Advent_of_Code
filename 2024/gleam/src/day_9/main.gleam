import gleam/bool
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

fn process_input(input) {
  let #(disk_map, _, _) =
    string.split(input, "")
    |> list.filter_map(int.parse)
    |> list.fold(#([], 0, True), fn(acc, val) {
      let #(disk_map, id, file) = acc
      case file {
        True -> #([#(val, id), ..disk_map], id, !file)
        False -> #([#(val, -1), ..disk_map], id + 1, !file)
      }
    })
  disk_map
}

fn compact(disk_map, rev_disk_map, index, compacted_id) {
  let assert [#(size, id), ..rest] = disk_map
  let assert [#(end_size, end_id), ..rev_rest] = rev_disk_map
  case id == -1 {
    True -> {
      use <- bool.guard(end_id <= compacted_id, 0)
      let amount = int.min(size, end_size)
      let disk_map = case size == amount {
        True -> rest
        False -> [#(size - amount, id), ..rest]
      }
      let rev_disk_map = case end_size == amount {
        True -> rev_rest
        False -> [#(end_size - amount, end_id), ..rev_rest]
      }
      let score = case amount > 0 {
        True -> end_id * int.sum(list.range(index, index + amount - 1))
        False -> 0
      }
      score + compact(disk_map, rev_disk_map, index + amount, compacted_id)
    }
    False -> {
      case id == end_id {
        True -> id * int.sum(list.range(index, index + end_size - 1))
        False ->
          id
          * int.sum(list.range(index, index + size - 1))
          + compact(rest, rev_disk_map, index + size, id)
      }
    }
  }
}

fn find_block(disk_map, item, index) {
  case item, disk_map {
    _, [] -> Error(Nil)
    #(_, id), [#(_, block_id), ..] if id == block_id -> Error(Nil)
    #(size, _), [#(block_size, -1), ..] if block_size >= size ->
      Ok(#(index, #(block_size, -1)))
    _, [_, ..rest] -> find_block(rest, item, index + 1)
  }
}

fn compact_files(disk_map, rev_disk_map) {
  let compacted =
    list.fold(rev_disk_map, disk_map, fn(acc, item) {
      let #(size, id) = item
      case find_block(acc, item, 0) {
        Error(_) -> acc
        Ok(#(index, #(place_size, _))) -> {
          let front = list.take(acc, index)
          let tail =
            list.drop(acc, index + 1)
            |> list.map(fn(block) {
              let #(block_size, block_id) = block
              case block_id == id {
                True -> #(block_size, -1)
                False -> block
              }
            })
          let middle = case place_size == size {
            True -> [#(size, id)]
            False -> [#(size, id), #(place_size - size, -1)]
          }
          list.append(front, middle)
          |> list.append(tail)
          |> list.fold([], fn(acc, block) {
            case block, acc {
              #(size, -1), [#(prev_size, -1), ..rest] -> [
                #(prev_size + size, -1),
                ..rest
              ]
              _, _ -> [block, ..acc]
            }
          })
          |> list.reverse()
        }
      }
    })
  let #(res, _) =
    list.fold(compacted, #(0, 0), fn(acc, block) {
      let #(res, index) = acc
      let #(size, id) = block
      case id == -1 {
        True -> #(res, index + size)
        False -> #(
          res + id * int.sum(list.range(index, index + size - 1)),
          index + size,
        )
      }
    })
  res
}

pub fn solve_part_1(input: String) -> Int {
  let rev_disk_map = process_input(input)
  let disk_map = list.reverse(rev_disk_map)
  let rev_disk_map =
    list.filter(rev_disk_map, fn(item) {
      let #(_, id) = item
      id != -1
    })
  compact(disk_map, rev_disk_map, 0, -1)
}

pub fn solve_part_2(input: String) -> Int {
  let rev_disk_map = process_input(input)
  let disk_map = list.reverse(rev_disk_map)
  let rev_disk_map =
    list.filter(rev_disk_map, fn(item) {
      let #(_, id) = item
      id != -1
    })
  compact_files(disk_map, rev_disk_map)
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_9/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
