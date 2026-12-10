open Core
open Stdio

let hand_power = function
  | [ 5 ] -> 7
  | [ 1; 4 ] -> 6
  | [ 2; 3 ] -> 5
  | [ 1; 1; 3 ] -> 4
  | [ 1; 2; 2 ] -> 3
  | [ 1; 1; 1; 2 ] -> 2
  | _ -> 1

let card_power = function
  | 'A' -> 14
  | 'K' -> 13
  | 'Q' -> 12
  | 'J' -> 11
  | 'T' -> 10
  | c -> Char.get_digit_exn c

let card_power_joker = function
  | 'A' -> 14
  | 'K' -> 13
  | 'Q' -> 12
  | 'J' -> 1
  | 'T' -> 10
  | c -> Char.get_digit_exn c

let compare_cards (a, b) =
  let a_power = card_power a in
  let b_power = card_power b in
  if a_power <> b_power then Some (a_power - b_power) else None

let compare_cards_joker (a, b) =
  let a_power = card_power_joker a in
  let b_power = card_power_joker b in
  if a_power <> b_power then Some (a_power - b_power) else None

let compare_hands (a, _) (b, _) =
  let a_counts =
    List.sort_and_group a ~compare:Char.compare
    |> List.map ~f:List.length |> List.sort ~compare
  in
  let b_counts =
    List.sort_and_group b ~compare:Char.compare
    |> List.map ~f:List.length |> List.sort ~compare
  in
  let a_power = hand_power a_counts in
  let b_power = hand_power b_counts in
  if a_power <> b_power then a_power - b_power
  else List.zip_exn a b |> List.find_map_exn ~f:compare_cards

let compare_hands_jokers (a, _) (b, _) =
  let a_jokers = List.count a ~f:(Char.( = ) 'J') in
  let a_norm = List.filter a ~f:(Char.( <> ) 'J') in
  let a_norm_counts =
    List.sort_and_group a_norm ~compare:Char.compare
    |> List.map ~f:List.length |> List.sort ~compare
  in
  let a_max_count = Option.value ~default:0 (List.last a_norm_counts) in
  let a_counts =
    List.rev a_norm_counts |> List.tl |> Option.value ~default:[]
    |> List.cons (a_max_count + a_jokers)
    |> List.rev
  in
  let b_jokers = List.count b ~f:(Char.( = ) 'J') in
  let b_norm = List.filter b ~f:(Char.( <> ) 'J') in
  let b_norm_counts =
    List.sort_and_group b_norm ~compare:Char.compare
    |> List.map ~f:List.length |> List.sort ~compare
  in
  let b_max_count = Option.value ~default:0 (List.last b_norm_counts) in
  let b_counts =
    List.rev b_norm_counts |> List.tl |> Option.value ~default:[]
    |> List.cons (b_max_count + b_jokers)
    |> List.rev
  in
  let a_power = hand_power a_counts in
  let b_power = hand_power b_counts in
  if a_power <> b_power then a_power - b_power
  else List.zip_exn a b |> List.find_map_exn ~f:compare_cards_joker

let process text compare =
  let lines = String.split_lines text in
  let hands =
    List.map lines ~f:(fun line ->
        let hand, bid = List.split_n (String.split ~on:' ' line) 1 in
        let hand = String.to_list (List.hd_exn hand) in
        let bid = int_of_string (List.hd_exn bid) in
        (hand, bid))
  in
  List.sort hands ~compare
  |> List.mapi ~f:(fun i (_, bid) -> bid * (i + 1))
  |> List.sum (module Int) ~f:Fn.id

let part_one text = process text compare_hands
let part_two text = process text compare_hands_jokers

let small_input =
  let text = In_channel.read_all "./day_7/input.small.txt" in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let large_input =
  let text = In_channel.read_all "./day_7/input.txt" in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let () =
  small_input;
  large_input
