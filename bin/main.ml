let () =
  Dream.run
  @@ Dream.logger
  @@ Dream.router [
    Dream.get "/" (fun _ -> Dream.html "Hello, Dream API!");
    Dream.get "/api/health" (fun _ -> Dream.json "{\"status\": \"ok\"}");
  ]