# Records mrk on a sample file, under an empty home: run `vhs src/content/projects/mrk-cli/demo/demo.tape` from the repository's root.

Output src/content/projects/mrk-cli/demo.mp4

Require mrk

Set Shell bash
Set FontSize 15
Set Width 1200
Set Height 720
Set Padding 24
Set TypingSpeed 60ms
Set Theme { "name": "mrk", "background": "#1b1815", "foreground": "#e8e1d5", "cursor": "#d98a5f", "selection": "#3b332b", "black": "#1b1815", "red": "#e0776a", "green": "#9cc08a", "yellow": "#e0b469", "blue": "#86a9cf", "magenta": "#cf94b8", "cyan": "#86c0b4", "white": "#d2cabd", "brightBlack": "#72695e", "brightRed": "#ea8d81", "brightGreen": "#b1d1a0", "brightYellow": "#ebc684", "brightBlue": "#9dbcdc", "brightMagenta": "#dcabc9", "brightCyan": "#9dd0c5", "brightWhite": "#f3eee5" }

Hide
Type 'export HOME="$(mktemp -d)" && cd src/content/projects/mrk-cli/demo && clear'
Enter
Show

Type "mrk -p --images never notes.md"
Sleep 400ms
Enter
Sleep 2500ms
Screenshot src/content/projects/mrk-cli/poster.png
Type@250ms "jjjjjjjjjjjjjj"
Sleep 3s
Type@250ms "kkkkkkkkkkkkkk"
Sleep 1s
