(lang dune 3.19)
(name dreamtest)
(generate_opam_files true)
(source
 (github LambdaByzantine/dreamtest))
(authors "LambdaByzantine")
(maintainers "LambdaByzantine")
(license LICENSE)

(package
 (name dreamtest)
 (synopsis "A test API")
 (description "A test API built with Dream")
 (depends
  ocaml
  dream)
 (tags
  ("dream" "api" "test")))