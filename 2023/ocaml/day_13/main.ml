open Core

let rec find_reflection block behind =
  match block with
  | [] | [ _ ] -> None
  | a :: b :: rest ->
      let longer, shorter =
        if List.length behind >= List.length rest then (behind, rest)
        else (rest, behind)
      in
      if
        List.is_prefix longer ~prefix:shorter ~equal:(List.equal Char.equal)
        && List.equal Char.equal a b
      then Some 1
      else
        Option.map
          ~f:(fun x -> x + 1)
          (find_reflection (b :: rest) (a :: behind))

let rec find_reflection_smudge block behind =
  match block with
  | [] | [ _ ] -> None
  | a :: b :: rest ->
      let zipped, _ =
        List.zip_with_remainder
          (List.concat (a :: behind))
          (List.concat (b :: rest))
      in
      if List.count zipped ~f:(fun (a, b) -> not @@ Char.equal a b) = 1 then
        Some 1
      else
        Option.map
          ~f:(fun x -> x + 1)
          (find_reflection_smudge (b :: rest) (a :: behind))

let part_one text =
  let blocks =
    Str.split (Str.regexp "\n\n") text
    |> List.map ~f:(fun block ->
           String.split_lines block |> List.map ~f:String.to_list)
  in
  List.sum
    (module Int)
    blocks
    ~f:(fun block ->
      let res =
        (100 * Option.value ~default:0 (find_reflection block []))
        + Option.value ~default:0
            (find_reflection (List.transpose_exn block) [])
      in
      (* let _ = printf "%d\n" res in *)
      res)

let part_two text =
  let blocks =
    Str.split (Str.regexp "\n\n") text
    |> List.map ~f:(fun block ->
           String.split_lines block |> List.map ~f:String.to_list)
  in
  List.sum
    (module Int)
    blocks
    ~f:(fun block ->
      let res =
        (100 * Option.value ~default:0 (find_reflection_smudge block []))
        + Option.value ~default:0
            (find_reflection_smudge (List.transpose_exn block) [])
      in
      (* let _ = printf "%d\n" res in *)
      res)

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two;
  print_endline ""

let () =
  solve "./day_13/input.small.txt";
  solve "./day_13/input.txt"