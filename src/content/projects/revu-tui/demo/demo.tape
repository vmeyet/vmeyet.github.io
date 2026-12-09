# Records revu on a made-up repository, with no forge and no token: run `vhs src/content/projects/revu-tui/demo/demo.tape` from the repository's root.

Output src/content/projects/revu-tui/demo.mp4

Require revu

Set Shell bash
Set FontSize 15
Set Width 1200
Set Height 720
Set Padding 24
Set TypingSpeed 60ms
Set Theme { "name": "revu", "background": "#16130f", "foreground": "#e6e0d6", "cursor": "#f08a4b", "selection": "#3a3027", "black": "#16130f", "red": "#e5746a", "green": "#8bc48a", "yellow": "#e0b060", "blue": "#7aa5d8", "magenta": "#d08bc0", "cyan": "#f08a4b", "white": "#cfc8bd", "brightBlack": "#6b6359", "brightRed": "#ef8a80", "brightGreen": "#a3d6a1", "brightYellow": "#ecc47e", "brightBlue": "#94b9e6", "brightMagenta": "#dea3d0", "brightCyan": "#f5a06a", "brightWhite": "#f2ede4" }

Hide
Type "source src/content/projects/revu-tui/demo/setup.sh && clear"
Enter
Show

Type "revu local"
Sleep 400ms
Enter
Sleep 2s
Type@400ms "jj"
Type@600ms "]c]c"
Sleep 1s
Screenshot src/content/projects/revu-tui/poster.png
Type "za"
Sleep 1500ms
Type "za"
Sleep 1s
Type "t"
Sleep 2s
Type "?"
Sleep 2500ms
Escape
Sleep 800ms
