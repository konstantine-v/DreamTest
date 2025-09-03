# Dreamtest

An example repository demonstrating a Bible API built with Dream framework in OCaml.

## Prerequisites

- Opam installed + local switch setup
- OCaml installed
- KJV Bible TSV file

## API Routes

- `GET /` - Hello message
- `GET /api/health` - Health check endpoint
- `GET /api/bible/verses` - Get all Bible verses
- `GET /api/bible/books` - Get list of Bible books
- `GET /api/bible/book/:book` - Get verses by book name
- `GET /api/bible/book/:book/chapter/:chapter` - Get verses by book and chapter
- `GET /api/bible/book/:book/chapter/:chapter/verse/:verse` - Get specific verse
- `GET /api/bible/frequency` - Get word frequency data
