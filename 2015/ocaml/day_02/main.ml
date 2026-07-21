open Core
open Core_bench

let order_triple x y z =
  if x < y
  then if x < z then x, Int.min y z, Int.max y z else z, x, y
  else if y < z
  then y, Int.min x z, Int.max x z
  else z, y, x
;;

let process_line line =
  let stripped = String.strip line in
  let parts = String.split stripped ~on:'x' in
  match parts with
  | [ l; w; h ] -> order_triple (Int.of_string l) (Int.of_string w) (Int.of_string h)
  | _ -> raise (Exn.create_s (Sexp.Atom "Invalid input format"))
;;

let process_input file =
  let lines = In_channel.input_lines file in
  List.map lines ~f:process_line
;;

let calculate_area (l, w, h) = (3 * l * w) + (2 * w * h) + (2 * h * l)
let calculate_ribbon (l, w, h) = (l * w * h) + (2 * l) + (2 * w)
let part1 input = List.fold input ~init:0 ~f:(fun acc area -> acc + calculate_area area)
let part2 input = List.fold input ~init:0 ~f:(fun acc area -> acc + calculate_ribbon area)

let () =
  let file = In_channel.create "input.txt" in
  if phys_equal (Sys_unix.file_exists "input-small.txt") `Yes
  then (
    let small_file = In_channel.create "input-small.txt" in
    let small_input = process_input small_file in
    printf "Small input =======\n";
    printf "Part 1: %d\n" (part1 small_input);
    printf "Part 2: %d\n" (part2 small_input));
  let input = process_input file in
  printf "Full input =======\n";
  printf "Part 1: %d\n" (part1 input);
  printf "Part 2: %d\n" (part2 input);
  Bench.bench
    [ Bench.Test.create ~name:"Part 1" (fun () -> part1 input)
    ; Bench.Test.create ~name:"Part 2" (fun () -> part2 input)
    ]
;;
