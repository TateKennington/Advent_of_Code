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

let part_one text =
  let grid = String.split_lines text |> List.map ~f:String.to_list in
  process grid [ ((0, 0), (0, 1)) ] []

let part_two text =
  let grid = String.split_lines text |> List.map ~f:String.to_list in
  let starts =
    List.concat
      [
        List.range 0 (List.length grid)
        |> List.map ~f:(fun row -> ((row, 0), (0, 1)));
        List.range 0 (List.length grid)
        |> List.map ~f:(fun row ->
               ((row, List.length (List.nth_exn grid row) - 1), (0, -1)));
        List.range 0 (List.length (List.nth_exn grid 0))
        |> List.map ~f:(fun col -> ((0, col), (1, 0)));
        List.range 0 (List.length (List.nth_exn grid 0))
        |> List.map ~f:(fun col -> ((List.length grid - 1, col), (-1, 0)));
      ]
  in
  List.map starts ~f:(fun start -> process grid [ start ] [])
  |> List.max_elt ~compare:Int.compare
  |> Option.value_exn

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two;
  print_endline ""

let () =
  solve "./day_16/input.small.txt";
  solve "./day_16/input.txt"