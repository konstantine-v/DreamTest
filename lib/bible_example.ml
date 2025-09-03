(** Example usage of bible_parser module *)

open Bible_parser

let () =
  match load_bible_data () with
  | None -> Printf.printf "Bible data file not found\n"
  | Some data ->
    Printf.printf "Loaded %d verses\n" (List.length data);
    
    (* Example: Get all books *)
    let books = data_books_list data in
    Printf.printf "Found %d books\n" (List.length books);
    
    (* Example: Get Genesis 1:1 *)
    (match get_verse "Genesis" 1 1 data with
     | None -> Printf.printf "Genesis 1:1 not found\n"
     | Some verse -> Printf.printf "%s %s: %s\n" 
         verse.book (format_verse_number verse) verse.text);
    
    (* Example: Get word frequencies (first 10) *)
    let freq = frequency_data data in
    let rec take n lst =
      match n, lst with
      | 0, _ | _, [] -> []
      | n, x :: xs -> x :: take (n - 1) xs
    in
    let top_10 = take 10 freq in
    Printf.printf "\nTop 10 most frequent words:\n";
    List.iter (fun (word, count) -> 
      Printf.printf "%s: %d\n" word count
    ) top_10
