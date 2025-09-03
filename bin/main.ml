(* open Dream *)
open Dreamtest.Bible_parser

let error_json = Dream.json ~code:404 "{\"error\": \"Bible data not found\"}"

let () =
  Dream.run
  @@ Dream.logger
  @@ Dream.router [
    Dream.get "/" (fun _ -> Dream.html "Hello, Dream API!");
    Dream.get "/api/health" (fun _ -> Dream.json "{\"status\": \"ok\"}");

    (* Bible API endpoints *)
    Dream.get "/api/bible/verses" (fun _ ->
      match load_bible_data () with
      | None -> error_json
      | Some data -> Dream.json (verses_to_json data)
    );
    
    Dream.get "/api/bible/books" (fun _ ->
      match load_bible_data () with
      | None -> error_json
      | Some data -> 
        let books = data_books_list data in
        Dream.json (books_to_json books)
    );
    
    Dream.get "/api/bible/book/:book" (fun request ->
      let book = Dream.param request "book" in
      match load_bible_data () with
      | None -> error_json
      | Some data ->
        let verses = verses_by_book book data in
        Dream.json (verses_to_json verses)
    );
    
    Dream.get "/api/bible/book/:book/chapter/:chapter" (fun request ->
      let book = Dream.param request "book" in
      let chapter = int_of_string (Dream.param request "chapter") in
      match load_bible_data () with
      | None -> error_json
      | Some data ->
        let verses = verses_by_chapter book chapter data in
        Dream.json (verses_to_json verses)
    );
    
    Dream.get "/api/bible/book/:book/chapter/:chapter/verse/:verse" (fun request ->
      let book = Dream.param request "book" in
      let chapter = int_of_string (Dream.param request "chapter") in
      let verse_num = int_of_string (Dream.param request "verse") in
      match load_bible_data () with
      | None -> error_json
      | Some data ->
        match get_verse book chapter verse_num data with
        | None -> error_json
        | Some verse -> Dream.json (verse_to_json verse)
    );
    
    Dream.get "/api/bible/frequency" (fun _ ->
      match load_bible_data () with
      | None -> error_json
      | Some data ->
        let freq = frequency_data data in
        Dream.json (frequency_to_json freq)
    );
    
    (* Dream.get "/api/bible/search/:query" (fun request ->
      let query = Dream.param request "query" in
      match load_bible_data () with
      | None -> error_json
      | Some data ->
        let matching_verses = List.filter (fun verse ->
          String.contains (String.lowercase_ascii verse.text) (String.lowercase_ascii query)
        ) data in
        Dream.json (verses_to_json matching_verses)
    ); *)
  ]