open Core

let part_one text =
  let cols =
    String.split_lines text |> List.map ~f:String.to_list |> List.transpose_exn
  in
  List.sum
    (module Int)
    cols
    ~f:(fun col ->
      fst
      @@ List.foldi col
           ~init:(0, List.length col)
           ~f:(fun i (total, x) c ->
             match c with
             | 'O' -> (total + x, x - 1)
             | '#' -> (total, List.length col - i - 1)
             | _ -> (total, x)))

let part_two text = 2

let solve file =
  let text = Stdio.In_channel.read_all file in
  let one = part_one text in
  let two = part_two text in
  printf "\n%d\n%d\n" one two;
  print_endline ""

let () =
  solve "./day_14/input.small.txt";
  solve "./day_14/input.txt"