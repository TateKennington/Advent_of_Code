open Core
open Core_bench

let update_floor floor c =
  match c with
  | '(' -> floor + 1
  | ')' -> floor - 1
  | _ -> raise (Exn.create_s (Sexp.Atom "Unexpected instruction"))
;;

let process_input file =
  let text = In_channel.input_all file in
  String.to_list (String.strip text)
;;

let part1 input = List.fold input ~init:0 ~f:update_floor

let rec part2 ?(count = 0) ?(floor = 0) l =
  match l with
  | head :: tail ->
    if floor < 0
    then count
    else part2 ~count:(count + 1) ~floor:(update_floor floor head) tail
  | _ -> raise (Exn.create_s (Sexp.Atom "Never went below zero"))
;;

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
