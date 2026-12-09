let count_divisible n divisors workers =
  let workers = max 1 (min workers n) in
  let chunk = (n + workers - 1) / workers in
  let domains = Array.init workers (fun id -> Domain.spawn (fun () ->
    let first = id * chunk + 1 in
    let last = min n ((id + 1) * chunk) in
    let total = ref 0 in
    for x = first to last do
      if List.exists (fun d -> d <> 0 && x mod d = 0) divisors then incr total
    done;
    !total)) in
  Array.fold_left (fun sum d -> sum + Domain.join d) 0 domains

let () =
  let n = if Array.length Sys.argv > 1 then int_of_string Sys.argv.(1) else 1000000 in
  let workers = if Array.length Sys.argv > 2 then int_of_string Sys.argv.(2) else 4 in
  let result = count_divisible n [3; 5; 7] workers in
  Printf.printf "Чисел от 1 до %d, кратных 3, 5 или 7: %d (доменов: %d)\n" n result workers
