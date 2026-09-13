open Core
open Core_bench

module S = Hash_set.Make (struct
    type t = int * int [@@deriving sexp, compare, hash]
  end)

let char_to_dir c =
  match c with
  | '<' -> -1, 0
  | '>' -> 1, 0
  | '^' -> 0, -1
  | 'v' -> 0, 1
  | _ -> 0, 0
;;

let add_dir (a, b) (x, y) = a + x, b + y
let process_line line = List.map (String.to_list line) ~f:char_to_dir
let process_input file = process_line (In_channel.input_line_exn file)

let part1 input =
  let set = S.of_list [ 0, 0 ] in
  let _ =
    List.fold input ~init:(0, 0) ~f:(fun pos dir ->
      Hash_set.add set (add_dir pos dir);
      add_dir pos dir)
  in
  Hash_set.length set
;;

let part2 input =
  let set = S.of_list [ 0, 0 ] in
  let _ =
    List.foldi
      input
      ~init:((0, 0), (0, 0))
      ~f:(fun i (pos_s, pos_r) dir ->
        if phys_equal (i % 2) 0
        then (
          Hash_set.add set (add_dir pos_s dir);
          add_dir pos_s dir, pos_r)
        else (
          Hash_set.add set (add_dir pos_r dir);
          pos_s, add_dir pos_r dir))
  in
  Hash_set.length set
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
