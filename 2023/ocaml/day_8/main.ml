open Core

let part_one text =
  let lines = String.split_lines text in
  let dirs, lines = List.split_n lines 1 in
  let dirs =
    List.hd_exn dirs |> String.strip |> String.to_list
    |> Sequence.cycle_list_exn
  in
  let adj =
    List.filter_map lines ~f:(fun line ->
        let arr = String.split ~on:' ' (Aoc.normalize_to_alphanum line) in
        match arr with
        | src :: left :: right :: _ -> Some (src, (left, right))
        | _ -> None)
  in
  let adj = Map.of_alist_exn (module String) adj in
  let _, dist =
    Sequence.fold_until dirs ~init:("AAA", 0) ~finish:Fn.id
      ~f:(fun (curr, dist) dir ->
        if String.equal curr "ZZZ" then Stop (curr, dist)
        else
          let left, right = Map.find_exn adj curr in
          Continue
            (match dir with 'L' -> (left, dist + 1) | _ -> (right, dist + 1)))
  in
  dist

let part_two text =
  let lines = String.split_lines text in
  let dirs, lines = List.split_n lines 1 in
  let dirs =
    List.hd_exn dirs |> String.strip |> String.to_list
    |> Sequence.cycle_list_exn
  in
  let adj =
    List.filter_map lines ~f:(fun line ->
        let arr = String.split ~on:' ' (Aoc.normalize_to_alphanum line) in
        match arr with
        | src :: left :: right :: _ -> Some (src, (left, right))
        | _ -> None)
  in
  let adj = Map.of_alist_exn (module String) adj in
  let start = Map.keys adj |> List.filter ~f:(String.is_suffix ~suffix:"A") in
  let _ =
    List.map start ~f:(fun node ->
        Sequence.fold_until dirs ~init:(node, 0) ~finish:Fn.id
          ~f:(fun (curr, dist) dir ->
            if String.is_suffix curr ~suffix:"Z" then
              let _ =
                printf "%d" dist;
                print_endline ""
              in
              Stop (curr, dist)
            else
              let left, right = Map.find_exn adj curr in
              Continue
                (match dir with
                | 'L' -> (left, dist + 1)
                | _ -> (right, dist + 1))))
  in
  0

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let () =
  solve "./day_8/input.small.txt";
  solve "./day_8/input.txt"
