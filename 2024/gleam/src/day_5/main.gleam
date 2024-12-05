import aoc_2024
import gleam/bool
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/result
import gleam/string
import simplifile

fn process_input(input) {
  let assert Ok(#(rules, problems)) = string.split_once(input, "\n\n")
  let graph =
    aoc_2024.get_lines(rules)
    |> list.fold(dict.new(), fn(acc, rule) {
      let assert [from, to] = aoc_2024.get_number_parts(rule)
      dict.upsert(acc, from, fn(val) {
        case val {
          option.None -> #([to], 0)
          option.Some(#(adj, count)) -> #([to, ..adj], count)
        }
      })
      |> dict.upsert(to, fn(val) {
        case val {
          option.None -> #([], 1)
          option.Some(#(adj, count)) -> #(adj, count + 1)
        }
      })
    })
  let problems =
    aoc_2024.get_lines(problems)
    |> list.map(aoc_2024.get_number_parts)
  #(graph, problems)
}

fn get_middle_number(nums) {
  list.take(nums, list.length(nums) / 2 + 1) |> list.last |> result.unwrap(0)
}

fn check_problem(graph, nums) {
  case nums {
    [] -> True
    [id, ..rest] -> {
      case dict.get(graph, id) {
        Error(_) -> check_problem(graph, rest)
        Ok(#(adj, 0)) -> check_problem(decrement_adj(graph, adj), rest)
        _ -> False
      }
    }
  }
}

fn remove_node(graph, id) {
  case dict.get(graph, id) {
    Error(_) -> graph
    Ok(#(adj, _)) -> decrement_adj(graph, adj)
  }
}

fn decrement_adj(graph, adj) {
  use acc, to <- list.fold(adj, graph)
  use <- bool.guard(!dict.has_key(acc, to), acc)
  use existing <- dict.upsert(acc, to)
  let assert option.Some(#(adj, incoming)) = existing
  #(adj, incoming - 1)
}

fn prune(graph, problem) {
  list.filter(dict.keys(graph), fn(key) { !list.contains(problem, key) })
  |> list.fold(graph, remove_node)
}

fn top_sort(graph, problem, sorted) {
  use <- bool.guard(list.is_empty(problem), sorted)
  let #(nodes, rest) =
    list.partition(problem, fn(id) {
      case dict.get(graph, id) {
        Error(_) -> True
        Ok(#(_, incoming)) -> incoming == 0
      }
    })
  let new_graph = list.fold(nodes, graph, remove_node)
  top_sort(new_graph, rest, list.append(sorted, nodes))
}

pub fn solve_part_1(input: String) -> Int {
  let #(graph, problems) = process_input(input)
  list.filter(problems, fn(problem) {
    check_problem(prune(graph, problem), problem)
  })
  |> list.map(get_middle_number)
  |> int.sum()
}

pub fn solve_part_2(input: String) -> Int {
  let #(graph, problems) = process_input(input)
  list.filter(problems, fn(problem) {
    !check_problem(prune(graph, problem), problem)
  })
  |> list.map(fn(problem) { top_sort(prune(graph, problem), problem, []) })
  |> list.map(get_middle_number)
  |> int.sum()
}

pub fn main() {
  let assert Ok(input) = simplifile.read("./src/day_5/in.txt")

  io.debug(solve_part_1(input))
  io.debug(solve_part_2(input))
}
