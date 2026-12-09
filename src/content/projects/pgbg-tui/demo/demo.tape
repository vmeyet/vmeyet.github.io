# Records pgbg on a throwaway database of made-up rows: run `vhs src/content/projects/pgbg-tui/demo/demo.tape` from the repository's root.
#
# Start the database first, and stop it after:
#   docker run -d --rm --name pgbg-demo -e POSTGRES_USER=nina -e POSTGRES_PASSWORD=demo -e POSTGRES_DB=shop -p 127.0.0.1:55432:5432 postgres:17-alpine
#   docker exec -i pgbg-demo psql -q -U nina -d shop < src/content/projects/pgbg-tui/demo/seed.sql
#   docker stop pgbg-demo

Output src/content/projects/pgbg-tui/demo.mp4

Require pgbg

Set Shell bash
Set FontSize 15
Set Width 1200
Set Height 720
Set Padding 24
Set TypingSpeed 45ms
Set Theme { "name": "pgbg", "background": "#10151b", "foreground": "#dbe2ea", "cursor": "#6aa7dd", "selection": "#22303f", "black": "#10151b", "red": "#e07a7a", "green": "#7cc5a0", "yellow": "#dcb86a", "blue": "#6f9fd8", "magenta": "#b99ad6", "cyan": "#6aa7dd", "white": "#c5ced8", "brightBlack": "#5d6a78", "brightRed": "#ea9090", "brightGreen": "#96d4b3", "brightYellow": "#e7c987", "brightBlue": "#8cb4e3", "brightMagenta": "#cab0e2", "brightCyan": "#86bbe8", "brightWhite": "#eef2f6" }

Hide
Type "source src/content/projects/pgbg-tui/demo/setup.sh && clear"
Enter
Show

Type "pgbg"
Sleep 400ms
Enter
Sleep 2s
Type "SELECT day, count(*) AS orders FROM orders GROUP BY day ORDER BY day"
Sleep 600ms
Enter
Sleep 2s
Tab
Sleep 500ms
Type "v"
Sleep 2s
Type "r"
Sleep 1500ms
Screenshot src/content/projects/pgbg-tui/poster.png
Sleep 1500ms
