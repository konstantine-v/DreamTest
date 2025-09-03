(** Bible text parsing utilities for KJV format *)

(** A single verse with all its metadata *)
type verse = {
  book : string;
  book_abbrev : string;
  book_number : int;
  chapter : int;
  verse_number : int;
  text : string;
}

(** Information about a book in the bible *)
type book_info = {
  name : string;
  abbreviation : string;
  number : int;
}

(** Check if resource files needed are present *)
val resource_data_exists : string -> bool

(** Convert TSV file data into a list of verse records *)
val data_to_list : string -> verse list

(** Format verse reference as chapter:verse *)
val format_verse_number : verse -> string

(** Remove punctuation from a string *)
val remove_punctuation : string -> string

(** Extract all verse text as a list of strings *)
val string_data : verse list -> string list

(** Create word frequency map from bible data *)
val frequency_data : verse list -> (string * int) list

(** Parse data file and gather information on the books *)
val data_books_list : verse list -> book_info list

(** Get verses for a specific book *)
val verses_by_book : string -> verse list -> verse list

(** Get verses for a specific chapter *)
val verses_by_chapter : string -> int -> verse list -> verse list

(** Get a specific verse *)
val get_verse : string -> int -> int -> verse list -> verse option

(** Convert verse to JSON string *)
val verse_to_json : verse -> string

(** Convert verse list to JSON string *)
val verses_to_json : verse list -> string

(** Convert book_info to JSON string *)
val book_to_json : book_info -> string

(** Convert book_info list to JSON string *)
val books_to_json : book_info list -> string

(** Convert frequency data to JSON string *)
val frequency_to_json : (string * int) list -> string

(** Load and parse the KJV bible data *)
val load_bible_data : unit -> verse list option
