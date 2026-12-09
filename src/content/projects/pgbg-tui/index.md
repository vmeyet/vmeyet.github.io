---
name: pgbg
repo: vmeyet/pgbg-tui
tagline: 'Read your PostgreSQL databases from the terminal: local, staging, and production behind a tunnel.'
problem: Query production Postgres without the fear of a stray write.
install: brew install vmeyet/tap/pgbg
mediaAlt: pgbg running a saved query on a local database, then showing the result as a bar chart.
features:
  - title: Read only
    text: By default. Each write asks first, even one inside a function call.
  - title: Tunnels
    text: Starts your ssh tunnel, or any other, and stops it when you quit.
  - title: Saved queries
    text: Plain .sql files, kept per connection and opened in $EDITOR.
    keys: [ctrl-x]
  - title: Charts
    text: Grouped bars, stacked bars or a line, in the terminal.
    keys: [v]
  - title: Production
    text: Its own frame colour, a short statement timeout, and pgbg doctor.
steps:
  items:
    - title: Add a connection
      text: Written to your config file, without a password.
      code: pgbg connection add local --tier local --url postgres://nina@localhost:5432/shop
    - title: Open the TUI
      text: On your first connection.
      code: pgbg
    - title: Run a statement
      text: Type it, then run it. F1 shows every key.
      keys: [⏎]
    - title: Chart the result
      text: As bars or a line, upright or on their side.
      keys: [v]
order: 4
---
