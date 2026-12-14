# Records vt-mermaid drawing a styled flowchart, a git graph and a gantt chart: run `vhs src/content/projects/vt-mermaid/demo/demo.tape` from the repository's root.
#
# The library has no command, so draw.rs colours each role. Build it first:
#   git clone https://github.com/vmeyet/vt-mermaid && cp src/content/projects/vt-mermaid/demo/draw.rs vt-mermaid/examples/
#   cargo build --manifest-path vt-mermaid/Cargo.toml --example draw
#   export VT_MERMAID="$PWD/vt-mermaid"

Output src/content/projects/vt-mermaid/demo.mp4

Set Shell bash
Set FontSize 18
Set Width 1200
Set Height 720
Set Padding 24
Set Theme { "name": "vt-mermaid", "background": "#181318", "foreground": "#ece6ee", "cursor": "#181318", "selection": "#33283a", "black": "#181318", "red": "#f076a0", "green": "#9cc79a", "yellow": "#e3b874", "blue": "#8fa8e0", "magenta": "#b496e6", "cyan": "#86c4c9", "white": "#cfc6d4", "brightBlack": "#6c6272", "brightRed": "#f590b3", "brightGreen": "#b2d6b0", "brightYellow": "#ecc98f", "brightBlue": "#a7bbe8", "brightMagenta": "#c6adee", "brightCyan": "#a0d3d7", "brightWhite": "#f5f0f6" }

Hide
Type "PS1='' && clear && bash src/content/projects/vt-mermaid/demo/show.sh"
Enter
Sleep 300ms
Show
Sleep 1500ms
Screenshot src/content/projects/vt-mermaid/poster.png
Sleep 10500ms
