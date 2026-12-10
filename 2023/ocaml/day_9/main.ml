open Core

let get_diffs arr =
  List.fold arr ~init:(None, []) ~f:(fun (previous, diffs) x ->
      match previous with
      | None -> (Some x, diffs)
      | Some previous -> (Some x, (x - previous) :: diffs))
  |> snd |> List.rev

let rec process arr =
  let diffs = get_diffs arr in
  match List.all_equal diffs ~equal with
  | Some x -> List.last_exn arr + x
  | _ -> List.last_exn arr + process diffs

let rec process2 arr =
  let diffs = get_diffs arr in
  match List.all_equal diffs ~equal with
  | Some x -> List.hd_exn arr - x
  | _ -> List.hd_exn arr - process2 diffs

let part_one text =
  let lines = String.split_lines text in
  let lines = List.map lines ~f:Aoc.int_list_of_string in
  List.sum (module Int) lines ~f:process

let part_two text =
  let lines = String.split_lines text in
  let lines = List.map lines ~f:Aoc.int_list_of_string in
  List.sum (module Int) lines ~f:process2

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let () =
  solve "./day_9/input.small.txt";
  solve "./day_9/input.txt"
