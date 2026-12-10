open Core
open Stdio
open Aoc

let ways_to_beat t d =
  let t = float_of_int t in
  let d = float_of_int d in
  let lower = 0.5 *. (t -. sqrt ((t ** 2.) -. (4. *. d))) in
  let higher = 0.5 *. (t +. sqrt ((t ** 2.) -. (4. *. d))) in
  let diff = Float.round_up higher -. Float.round_down lower -. 1. in
  int_of_float diff

let part_one text =
  let lists = List.split_n (String.split_lines text) 1 in
  let times, distances = Tuple2.map lists ~f:List.hd_exn in
  let times =
    String.chop_prefix_exn times ~prefix:"Time: " |> int_list_of_string
  in
  let distances =
    String.chop_prefix_exn distances ~prefix:"Distance: " |> int_list_of_string
  in
  List.map2_exn times distances ~f:ways_to_beat |> List.fold ~init:1 ~f:( * )

let part_two text =
  let lists = List.split_n (String.split_lines text) 1 in
  let times, distances = Tuple2.map lists ~f:List.hd_exn in
  let t =
    String.chop_prefix_exn times ~prefix:"Time: "
    |> Str.global_replace (Str.regexp " ") ""
    |> int_of_string
  in
  let d =
    String.chop_prefix_exn distances ~prefix:"Distance: "
    |> Str.global_replace (Str.regexp " ") ""
    |> int_of_string
  in
  ways_to_beat t d

let small_input =
  let text = In_channel.read_all "./day_6/input.small.txt" in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let large_input =
  let text = In_channel.read_all "./day_6/input.txt" in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let () =
  small_input;
  large_input
