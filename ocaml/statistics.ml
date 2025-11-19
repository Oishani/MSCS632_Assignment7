(* Helper function to calculate sum of a list *)
let sum lst = List.fold_left (+) 0 lst

(* Helper function to convert int to float *)
let float_of_int_list lst = List.map float_of_int lst

(* Calculate mean using fold *)
let calculate_mean lst =
  match lst with
  | [] -> 0.0
  | _ -> 
      let total = sum lst in
      float_of_int total /. float_of_int (List.length lst)

(* Sort list using built-in sort *)
let sort_list lst = List.sort compare lst

(* Calculate median *)
let calculate_median lst =
  match lst with
  | [] -> 0.0
  | _ ->
      let sorted = sort_list lst in
      let len = List.length sorted in
      let nth = List.nth sorted in
      if len mod 2 = 0 then
        let mid1 = nth (len / 2 - 1) in
        let mid2 = nth (len / 2) in
        float_of_int (mid1 + mid2) /. 2.0
      else
        float_of_int (nth (len / 2))

(* Calculate frequency map using fold *)
let build_frequency_map lst =
  List.fold_left (fun acc x ->
    let count = try List.assoc x acc with Not_found -> 0 in
    (x, count + 1) :: (List.remove_assoc x acc)
  ) [] lst

(* Find maximum frequency *)
let max_frequency freq_map =
  List.fold_left (fun max_freq (_, count) ->
    if count > max_freq then count else max_freq
  ) 0 freq_map

(* Calculate mode *)
let calculate_mode lst =
  match lst with
  | [] -> []
  | _ ->
      let freq_map = build_frequency_map lst in
      let max_freq = max_frequency freq_map in
      List.map fst (List.filter (fun (_, count) -> count = max_freq) freq_map)
      |> List.sort compare

(* Convert list to string *)
let list_to_string lst =
  "[" ^ (String.concat ", " (List.map string_of_int lst)) ^ "]"

(* Convert float to string with 2 decimal places *)
let format_float f =
  Printf.sprintf "%.2f" f

(* Print statistics *)
let print_statistics lst =
  print_endline "Statistics Calculator (OCaml - Functional)";
  print_endline "==========================================";
  print_endline "";
  
  Printf.printf "Input data: %s\n" (list_to_string lst);
  Printf.printf "Data size: %d\n\n" (List.length lst);
  
  let mean = calculate_mean lst in
  Printf.printf "Mean: %s\n" (format_float mean);
  
  let median = calculate_median lst in
  Printf.printf "Median: %s\n" (format_float median);
  
  let modes = calculate_mode lst in
  Printf.printf "Mode: ";
  match modes with
  | [] -> print_endline "None"
  | [x] -> Printf.printf "%d\n" x
  | _ -> Printf.printf "%s\n" (list_to_string modes)

(* Main function *)
let () =
  (* Default dataset *)
  let default_data = [5; 2; 8; 2; 9; 1; 5; 5; 7; 3] in
  
  (* Parse command line arguments or use default *)
  let data = 
    if Array.length Sys.argv > 1 then
      Array.to_list (Array.sub Sys.argv 1 (Array.length Sys.argv - 1))
      |> List.map int_of_string
    else
      default_data
  in
  
  print_statistics data
