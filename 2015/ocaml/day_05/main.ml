open Core
open Core_bench

let vowels = [ 'a'; 'e'; 'i'; 'o'; 'u' ]
let illegal_pairs = [ 'a', 'b'; 'c', 'd'; 'x', 'y'; 'p', 'q' ]
let pair_eq (a, b) (x, y) = Char.equal a x && Char.equal b y

let rec process input =
  let vowel_count = ref 0 in
  let double_count = ref 0 in
  let illegal = ref false in
  let prev = ref None in
  List.iter input ~f:(fun a ->
    if List.mem vowels a ~equal:phys_equal then vowel_count := !vowel_count + 1;
    (match !prev with
     | Some b ->
       if List.mem illegal_pairs (b, a) ~equal:pair_eq then illegal := true;
       if phys_equal b a then double_count := !double_count + 1
     | _ -> ());
    prev := Some a);
  !vowel_count >= 3 && !double_count >= 1 && not !illegal
;;

let process_line line = String.to_list (String.strip line)

let process_input file =
  let lines = String.split_lines (In_channel.input_all file) in
  List.map lines ~f:process_line
;;

let part1 input = List.count ~f:process input
let part2 input = 0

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
