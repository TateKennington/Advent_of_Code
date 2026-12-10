open Core

let rec process factor total total_count lines =
  match lines with
  | [] -> 0
  | line :: rest ->
      let count = List.count line ~f:(Char.equal '#') in
      let res = count * total in
      let total_count = total_count + count in
      let total =
        if count = 0 then total + (total_count * factor)
        else total + total_count
      in
      res + process factor total total_count rest

let solve factor text =
  let grid = String.split_lines text |> List.map ~f:String.to_list in
  let row_sum = process factor 0 0 grid in
  let col_sum = process factor 0 0 (List.transpose_exn grid) in
  row_sum + col_sum

let part_one = solve 2
let part_two = solve 1000000

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let () =
  solve "./day_11/input.small.txt";
  solve "./day_11/input.txt"