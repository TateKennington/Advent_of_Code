open Core

let normalize line regexp =
  Str.global_replace regexp " " line
  |> Str.global_replace (Str.regexp " +") " "
  |> String.strip

let normalize_to_num line = normalize line (Str.regexp "[^ 0-9]")
let normalize_to_alphanum line = normalize line (Str.regexp "[^ 0-9a-zA-Z]")

let int_list_of_string s =
  String.split s ~on:' ' |> List.filter_map ~f:int_of_string_opt
