open Core

let hash line =
  String.to_list line
  |> List.fold ~init:0 ~f:(fun acc c -> (Char.to_int c + acc) * 17 % 256)

let part_one text = String.split ~on:',' text |> List.sum (module Int) ~f:hash

let part_two text =
  let lines = String.split ~on:',' text in
  let lines =
    List.map lines ~f:(fun line ->
        let id = Str.global_replace (Str.regexp "\\(-\\|=[0-9]\\)$") "" line in
        let hash = hash id in
        let arg =
          Option.( >>= ) (String.to_list line |> List.last) Char.get_digit
        in
        (hash, id, arg))
  in
  let lines =
    List.sort lines ~compare:(fun a b ->
        Int.compare (Tuple3.get1 a) (Tuple3.get1 b))
  in
  let boxes =
    List.group lines ~break:(fun a b ->
        not @@ Int.equal (Tuple3.get1 a) (Tuple3.get1 b))
  in
  List.sum
    (module Int)
    boxes
    ~f:(fun ops ->
      let box = Tuple3.get1 @@ List.hd_exn ops in
      List.fold ops ~init:[] ~f:(fun lens (_, id, arg) ->
          match arg with
          | Some x ->
              if
                List.mem lens (id, x) ~equal:(fun a b ->
                    String.equal (fst a) (fst b))
              then
                List.map lens ~f:(fun l ->
                    if String.equal (fst l) id then (id, x) else l)
              else List.append lens [ (id, x) ]
          | None ->
              List.filter lens ~f:(fun l -> not @@ String.equal (fst l) id))
      |> List.mapi ~f:(fun i (_, arg) -> (box + 1) * (i + 1) * arg)
      |> List.sum (module Int) ~f:Fn.id)

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two;
  print_endline ""

let () =
  solve "./day_15/input.small.txt";
  solve "./day_15/input.txt"