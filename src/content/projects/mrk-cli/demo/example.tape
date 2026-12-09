# Shoots rendered.png, the right side of the page's example, and a GIF that git ignores: run `vhs src/content/projects/mrk-cli/demo/example.tape` from the repository's root.

Output src/content/projects/mrk-cli/demo/example.gif

Require mrk

Set Shell bash
Set FontSize 15
Set Width 720
Set Height 520
Set Padding 24
Set Theme { "name": "mrk", "background": "#1b1815", "foreground": "#e8e1d5", "cursor": "#1b1815", "selection": "#3b332b", "black": "#1b1815", "red": "#e0776a", "green": "#9cc08a", "yellow": "#e0b469", "blue": "#86a9cf", "magenta": "#cf94b8", "cyan": "#86c0b4", "white": "#d2cabd", "brightBlack": "#72695e", "brightRed": "#ea8d81", "brightGreen": "#b1d1a0", "brightYellow": "#ebc684", "brightBlue": "#9dbcdc", "brightMagenta": "#dcabc9", "brightCyan": "#9dd0c5", "brightWhite": "#f3eee5" }

Hide
Type 'export HOME="$(mktemp -d)" PS1="" && cd src/content/projects/mrk-cli/demo && clear && mrk example.md'
Enter
Sleep 2s
Show
Sleep 500ms
Screenshot src/content/projects/mrk-cli/rendered.png
Sleep 500ms
