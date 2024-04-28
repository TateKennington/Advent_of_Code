open Core

(* Define a module for tuples of ints *)
module IntPair = struct
  type t = int * int

  let compare = Tuple2.compare ~cmp1:Int.compare ~cmp2:Int.compare
  let sexp_of_t = Tuple2.sexp_of_t Int.sexp_of_t Int.sexp_of_t
  let t_of_sexp = Tuple2.t_of_sexp Int.t_of_sexp Int.t_of_sexp
end

(* Create a set with tuples of ints as keys *)
module IntPairSet = Set.Make (IntPair)

let tuple_equal = Tuple2.equal ~eq1:equal ~eq2:equal

let rec process grid queue seen dists =
  if List.is_empty queue then
    (Option.value_exn (List.max_elt dists ~compare), seen)
  else
    let (row, col), dist = List.hd_exn queue in
    let queue = List.tl_exn queue in
    let seen = (row, col) :: seen in
    let dists = dist :: dists in
    let candidates =
      match List.nth_exn (List.nth_exn grid row) col with
      | 'S' -> [ (row + 1, col); (row, col + 1) ]
      | '7' -> [ (row, col - 1); (row + 1, col) ]
      | 'J' -> [ (row - 1, col); (row, col - 1) ]
      | 'F' -> [ (row + 1, col); (row, col + 1) ]
      | 'L' -> [ (row, col + 1); (row - 1, col) ]
      | '|' -> [ (row + 1, col); (row - 1, col) ]
      | '-' -> [ (row, col + 1); (row, col - 1) ]
      | _ -> []
    in
    let candidates =
      List.filter candidates ~f:(fun c ->
          (not (List.mem seen c ~equal:tuple_equal))
          && not
               (List.mem queue (c, dist) ~equal:(fun (a, _) (b, _) ->
                    tuple_equal a b)))
    in
    let candidates = List.map candidates ~f:(fun c -> (c, dist + 1)) in
    process grid (List.append queue candidates) seen dists

let parse_input text =
  let grid = List.map (String.split_lines text) ~f:String.to_list in
  let start =
    List.find_mapi_exn grid ~f:(fun row line ->
        let col_opt =
          List.find_mapi line ~f:(fun col c ->
              if Char.equal c 'S' then Some col else None)
        in
        match col_opt with Some col -> Some (row, col) | _ -> None)
  in
  (grid, start)

let part_one text =
  let grid, start = parse_input text in
  let dist, _ = process grid [ (start, 0) ] [] [] in
  dist

let part_two text =
  let grid, start = parse_input text in
  let _, seen = process grid [ (start, 0) ] [] [] in
  let seen = IntPairSet.of_list seen in
  let counts =
    List.mapi grid ~f:(fun row line ->
        List.foldi line ~init:(0, false) ~f:(fun col (total, inside) c ->
            let in_seen = IntPairSet.mem seen (row, col) in
            if in_seen then
              match c with
              | 'J' | 'L' | '|' -> (total, not inside)
              | _ -> (total, inside)
            else if inside then (total + 1, inside)
            else (total, inside)))
  in
  List.sum (module Int) counts ~f:fst

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two

let () =
  solve "./day_10/input.small.txt";
  solve "./day_10/input.txt"