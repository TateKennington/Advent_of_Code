open Core
open Core_bench

let rec process input x ~prefix =
  let candidate = String.append input (Int.to_string x) in
  let md5 = Md5.to_hex (Md5.digest_string candidate) in
  if String.is_prefix md5 ~prefix then x else process input (x + 1) ~prefix
;;

(*
let process input _ ~prefix =
  let x = ref 1 in
  let found = ref false in
  while not !found do
    x := !x + 1;
    let candidate = String.append input (Int.to_string !x) in
    let md5 = Md5.to_hex (Md5.digest_string candidate) in
    found := String.is_prefix md5 ~prefix
  done;
  !x
;;
*)

let process_input file = String.strip (In_channel.input_all file)
let part1 input = process input 0 ~prefix:"00000"
let part2 input = process input 0 ~prefix:"000000"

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
