(** Bible text parsing utilities for KJV format *)
module Bible_parser = Bible_parser

let data_loc = "resources/"
let data_bible_name = "kjv.tsv"
let data_bible_loc = data_loc ^ data_bible_name

type verse = {
  book : string;
  book_abbrev : string;
  book_number : int;
  chapter : int;
  verse_number : int;
  text : string;
}

type book_info = {
  name : string;
  abbreviation : string;
  number : int;
}

(** Check if resource files needed are present *)
let resource_data_exists file =
  match file with
  | "data" -> Sys.file_exists data_bible_loc
  | _ -> Sys.file_exists data_bible_loc

(** Parse a TSV line into a verse record *)
let parse_verse_line line =
  match String.split_on_char '\t' line with
  | [book; abbrev; book_num_str; chapter_str; verse_str; text] ->
    Some {
      book;
      book_abbrev = abbrev;
      book_number = int_of_string book_num_str;
      chapter = int_of_string chapter_str;
      verse_number = int_of_string verse_str;
      text;
    }
  | _ -> None

(** Convert TSV file data into a list of verse records *)
let data_to_list file =
  let ic = open_in file in
  let rec read_lines acc =
    try
      let line = input_line ic in
      match parse_verse_line line with
      | Some verse -> read_lines (verse :: acc)
      | None -> read_lines acc
    with End_of_file ->
      close_in ic;
      List.rev acc
  in
  read_lines []

(** Format verse reference as chapter:verse *)
let format_verse_number verse =
  Printf.sprintf "%d:%d" verse.chapter verse.verse_number

(** Remove punctuation from a string *)
let remove_punctuation w =
  let punctuation = "\"',.?!:;()$%&*/[]{}\\_" in
  let is_punct c = String.contains punctuation c in
  let chars = List.of_seq (String.to_seq w) in
  let filtered = List.filter (fun c -> not (is_punct c)) chars in
  String.of_seq (List.to_seq filtered)

(** Extract all verse text as a list of strings *)
let string_data data =
  List.map (fun verse -> verse.text) data

(** Create word frequency map from bible data *)
let frequency_data data =
  let text_list = string_data data in
  let combined_text = String.concat " " text_list in
  let clean_text = remove_punctuation (String.lowercase_ascii combined_text) in
  let words = String.split_on_char ' ' clean_text |> List.filter (fun w -> w <> "") in
  let count_map = Hashtbl.create 10000 in
  List.iter (fun word ->
    let current = try Hashtbl.find count_map word with Not_found -> 0 in
    Hashtbl.replace count_map word (current + 1)
  ) words;
  let freq_list = Hashtbl.fold (fun word count acc -> (word, count) :: acc) count_map [] in
  List.sort (fun (_, a) (_, b) -> compare b a) freq_list

(** Parse data file and gather information on the books *)
let data_books_list data =
  let books = List.map (fun verse -> {
    name = verse.book;
    abbreviation = verse.book_abbrev;
    number = verse.book_number;
  }) data in
  let unique_books = List.sort_uniq (fun a b -> compare a.number b.number) books in
  unique_books

(** Get verses for a specific book *)
let verses_by_book book_name data =
  List.filter (fun verse -> verse.book = book_name) data

(** Get verses for a specific chapter *)
let verses_by_chapter book_name chapter_num data =
  List.filter (fun verse -> 
    verse.book = book_name && verse.chapter = chapter_num
  ) data

(** Get a specific verse *)
let get_verse book_name chapter_num verse_num data =
  List.find_opt (fun verse ->
    verse.book = book_name && 
    verse.chapter = chapter_num && 
    verse.verse_number = verse_num
  ) data

(** Convert verse to JSON string *)
let verse_to_json verse =
  Printf.sprintf "{\"book\":\"%s\",\"book_abbrev\":\"%s\",\"book_number\":%d,\"chapter\":%d,\"verse_number\":%d,\"text\":\"%s\"}"
    verse.book verse.book_abbrev verse.book_number verse.chapter verse.verse_number verse.text

(** Convert verse list to JSON string *)
let verses_to_json verses =
  let json_verses = List.map verse_to_json verses in
  "[" ^ String.concat "," json_verses ^ "]"

(** Convert book_info to JSON string *)
let book_to_json book =
  Printf.sprintf "{\"name\":\"%s\",\"abbreviation\":\"%s\",\"number\":%d}"
    book.name book.abbreviation book.number

(** Convert book_info list to JSON string *)
let books_to_json books =
  let json_books = List.map book_to_json books in
  "[" ^ String.concat "," json_books ^ "]"

(** Convert frequency data to JSON string *)
let frequency_to_json freq =
  let json_items = List.map (fun (word, count) ->
    Printf.sprintf "{\"word\":\"%s\",\"count\":%d}" word count
  ) freq in
  "[" ^ String.concat "," json_items ^ "]"

(** Load and parse the KJV bible data *)
let load_bible_data () =
  if resource_data_exists "data" then
    Some (data_to_list data_bible_loc)
  else
    None
