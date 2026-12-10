open Core

module Memo = struct
  type t = int * int * char

  let compare =
    Tuple3.compare ~cmp1:Int.compare ~cmp2:Int.compare ~cmp3:Char.compare

  let sexp_of_t = Tuple3.sexp_of_t Int.sexp_of_t Int.sexp_of_t Char.sexp_of_t
  let t_of_sexp = Tuple3.t_of_sexp Int.t_of_sexp Int.t_of_sexp Char.t_of_sexp
end

module MemoMap = Map.Make (Memo)

let memo = ref MemoMap.empty

let rec process springs groups prev =
  if MemoMap.mem !memo (List.length springs, List.length groups, prev) then
    MemoMap.find_exn !memo (List.length springs, List.length groups, prev)
  else if List.is_empty groups then
    if List.exists springs ~f:(Char.equal '#') then 0 else 1
  else if
    List.is_empty springs
    || (Char.equal '#' prev && Char.equal '#' (List.hd_exn springs))
  then 0
  else
    let hd_group, tl_groups = List.split_n groups 1 in
    let hd_group = List.hd_exn hd_group in
    let window, tl_springs = List.split_n springs hd_group in
    if
      List.length window < hd_group
      || List.exists window ~f:(Char.equal '.')
      || Char.equal prev '#'
    then
      let res =
        if Char.equal (List.hd_exn springs) '#' then 0
        else process (List.tl_exn springs) groups (List.hd_exn springs)
      in
      let _ =
        memo :=
          MemoMap.add_exn !memo
            ~key:(List.length springs, List.length groups, prev)
            ~data:res
      in
      res
    else
      let res =
        process tl_springs tl_groups '#'
        +
        if Char.equal (List.hd_exn springs) '#' then 0
        else process (List.tl_exn springs) groups (List.hd_exn springs)
      in
      let _ =
        memo :=
          MemoMap.add_exn !memo
            ~key:(List.length springs, List.length groups, prev)
            ~data:res
      in
      res

let part_one text =
  let lines = String.split_lines text in
  List.sum
    (module Int)
    lines
    ~f:(fun line ->
      let springs =
        String.to_list @@ List.hd_exn @@ String.split line ~on:' '
      in
      let groups = Aoc.int_list_of_string @@ Aoc.normalize_to_num line in
      let _ = memo := MemoMap.empty in
      let res = process springs groups '.' in
      res)

let part_two text =
  let lines = String.split_lines text in
  List.sum
    (module Int)
    lines
    ~f:(fun line ->
      let springs =
        String.to_list @@ List.hd_exn @@ String.split line ~on:' '
      in
      let groups = Aoc.int_list_of_string @@ Aoc.normalize_to_num line in
      let springs = List.append springs [ '?' ] in
      let springs =
        List.append springs springs
        |> List.append springs |> List.append springs |> List.append springs
      in
      let springs = List.rev @@ List.drop (List.rev springs) 1 in
      let groups =
        List.append groups groups |> List.append groups |> List.append groups
        |> List.append groups
      in
      let _ = memo := MemoMap.empty in
      let res = process springs groups '.' in
      res)

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two;
  print_endline ""

let () =
  solve "./day_12/input.small.txt";
  solve "./day_12/input.txt"