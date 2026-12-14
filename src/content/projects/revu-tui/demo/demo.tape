# Records revu on a made-up repository, with no forge and no token, in the colours of its logo: run `vhs src/content/projects/revu-tui/demo/demo.tape` from the repository's root.

Output src/content/projects/revu-tui/demo.mp4

Require revu

Set Shell bash
Set FontSize 15
Set Width 1200
Set Height 720
Set Padding 24
Set TypingSpeed 60ms
Set Theme { "name": "revu", "background": "#191f2a", "foreground": "#dbe3ee", "cursor": "#da525d", "selection": "#2b3546", "black": "#191f2a", "red": "#da525d", "green": "#00b49b", "yellow": "#e0b667", "blue": "#6f9fe0", "magenta": "#c58be0", "cyan": "#00b49b", "white": "#c3cedc", "brightBlack": "#5f6c80", "brightRed": "#f0717b", "brightGreen": "#3fd6bf", "brightYellow": "#ecc98a", "brightBlue": "#93b8ec", "brightMagenta": "#d6a8ea", "brightCyan": "#3fd6bf", "brightWhite": "#f1f5fa" }

Hide
Type "source src/content/projects/revu-tui/demo/setup.sh && clear"
Enter
Show

Type "revu local"
Sleep 400ms
Enter
Sleep 1500ms
Type@400ms "]c]c]c"
Type@150ms "jjjjjj"
Sleep 500ms
Type "c"
Sleep 500ms
Type@40ms "Say the limit in the error message."
Sleep 500ms
Enter
Sleep 1500ms
Screenshot src/content/projects/revu-tui/poster.png
Sleep 1s
Type "t"
Sleep 1500ms
Type "?"
Sleep 2s
Escape
Sleep 500ms
