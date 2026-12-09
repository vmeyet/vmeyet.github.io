---
name: pgbg
repo: vmeyet/pgbg-tui
tagline: 'Read your PostgreSQL databases from the terminal: local, staging, and production behind a tunnel.'
accent: '#3b7bbf'
install: brew install vmeyet/tap/pgbg
features:
  - Read only by default. Each write asks first, even one inside a function call.
  - Starts your ssh (or any other) tunnel, and stops it when you quit.
  - Saved queries are plain .sql files, kept per connection and opened in $EDITOR.
  - Charts in the terminal, as grouped bars, stacked bars or a line.
  - Safe on production, with its own frame colour, a short statement timeout and pgbg doctor.
order: 4
---

## Quick start

```sh
pgbg connection add local --tier local --url postgres://nina@localhost:5432/shop
pgbg
```

The first command writes the connection to your config file.
The second opens the TUI on your first connection: type a statement, press enter to run it, and F1 to see every key.
