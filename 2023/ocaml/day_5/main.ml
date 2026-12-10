open Core
open Stdio
open Aoc

let part_one text =
  let blocks = Str.split (Str.regexp "\n\n") text in
  let seeds, blocks = List.split_n blocks 1 in
  let seeds =
    List.hd_exn seeds |> String.split ~on:' ' |> List.tl_exn
    |> List.map ~f:int_of_string
  in
  let blocks =
    List.map blocks ~f:(fun block ->
        List.tl_exn (String.split_lines block)
        |> List.map ~f:int_list_of_string
        |> List.filter_map ~f:(function
             | dest :: src :: l :: _ -> Some (src, dest, l)
             | _ -> None))
  in
  let locations =
    List.map seeds ~f:(fun seed ->
        List.fold blocks ~init:seed ~f:(fun curr b ->
            let found =
              List.find b ~f:(fun (src, _, l) -> curr >= src && curr <= src + l)
            in
            match found with
            | Some (src, dest, _) -> curr - src + dest
            | None -> curr))
  in
  let res = List.min_elt locations ~compare in
  match res with Some res -> res | None -> 0

let intersect (src_start, dest_start, length) (curr_start, curr_end) =
  let src_end = src_start + length in
  let left = Int.max src_start curr_start in
  let right = Int.min curr_end src_end in
  if right < left then ([], [ (curr_start, curr_end) ])
  else
    let remaining = [] in
    let remaining =
      if curr_start <= left - 1 then (curr_start, left - 1) :: remaining
      else remaining
    in
    let remaining =
      if right + 1 <= curr_end then (right + 1, curr_end) :: remaining
      else remaining
    in
    ( [ (dest_start + left - src_start, dest_start + right - src_start) ],
      remaining )

let part_two text =
  let blocks = Str.split (Str.regexp "\n\n") text in
  let seeds, blocks = List.split_n blocks 1 in
  let seeds = List.hd_exn seeds |> String.split ~on:' ' |> List.tl_exn in
  let ranges =
    List.map seeds ~f:int_of_string
    |> List.chunks_of ~length:2
    |> List.filter_map ~f:(function
         | start :: length :: _ -> Some (start, start + length)
         | _ -> None)
  in
  let blocks =
    List.map blocks ~f:(fun block ->
        String.split_lines block |> List.tl_exn
        |> List.map ~f:int_list_of_string
        |> List.filter_map ~f:(function
             | dest :: src :: l :: _ -> Some (src, dest, l)
             | _ -> None))
  in
  let locations =
    List.fold blocks ~init:ranges ~f:(fun ranges block ->
        List.map ranges ~f:(fun range ->
            let res, remaining =
              List.fold block ~init:([], [ range ])
                ~f:(fun (res, remaining) b ->
                  List.map remaining ~f:(intersect b)
                  |> List.fold ~init:(res, []) ~f:(Tuple2.map2 ~f:List.append))
            in
            List.append res remaining)
        |> List.concat)
  in
  let res = List.map locations ~f:fst |> List.min_elt ~compare in
  match res with Some res -> res | None -> 0

let small_input =
  let text = In_channel.read_all "./day_5/input.small.txt" in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let large_input =
  let text = In_channel.read_all "./day_5/input.txt" in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let () =
  small_input;
  large_input
