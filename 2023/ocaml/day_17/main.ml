open Core

let take_step grid (row, col) dir =
  let c = List.nth_exn (List.nth_exn grid row) col in
  let dirs =
    match (c, dir) with
    | '/', (0, 1) -> [ (-1, 0) ]
    | '/', (1, 0) -> [ (0, -1) ]
    | '/', (0, -1) -> [ (1, 0) ]
    | '/', (-1, 0) -> [ (0, 1) ]
    | '\\', (0, 1) -> [ (1, 0) ]
    | '\\', (1, 0) -> [ (0, 1) ]
    | '\\', (0, -1) -> [ (-1, 0) ]
    | '\\', (-1, 0) -> [ (0, -1) ]
    | '-', (0, _) -> [ dir ]
    | '-', (_, 0) -> [ (0, -1); (0, 1) ]
    | '|', (_, 0) -> [ dir ]
    | '|', (0, _) -> [ (-1, 0); (1, 0) ]
    | _ -> [ dir ]
  in
  List.filter_map dirs ~f:(fun (x, y) ->
      if row + x >= List.length grid || row + x < 0 then None
      else if
        col + y >= List.length (List.nth_exn grid (row + x)) || col + y < 0
      then None
      else Some ((row + x, col + y), (x, y)))

let rec process grid queue seen =
  if List.is_empty queue then
    List.map seen ~f:fst
    |> List.dedup_and_sort
         ~compare:(Tuple2.compare ~cmp1:Int.compare ~cmp2:Int.compare)
    |> List.length
  else
    let pos, dir = List.hd_exn queue in
    let seen =
      if
        not
        @@ List.mem seen (pos, dir)
             ~equal:
               (Tuple2.equal
                  ~eq1:(Tuple2.equal ~eq1:Int.equal ~eq2:Int.equal)
                  ~eq2:(Tuple2.equal ~eq1:Int.equal ~eq2:Int.equal))
      then (pos, dir) :: seen
      else seen
    in
    let next = take_step grid pos dir in
    let next =
      List.filter next ~f:(fun x ->
          not
          @@ List.mem seen x
               ~equal:
                 (Tuple2.equal
                    ~eq1:(Tuple2.equal ~eq1:Int.equal ~eq2:Int.equal)
                    ~eq2:(Tuple2.equal ~eq1:Int.equal ~eq2:Int.equal)))
    in
    process grid (List.append (List.tl_exn queue) next) seen

let part_one text = 1
let part_two text = 2

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two;
  print_endline ""

let () =
  solve "./day_17/input.small.txt";
  solve "./day_17/input.txt"