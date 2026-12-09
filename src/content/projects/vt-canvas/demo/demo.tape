# Records two examples of vt-canvas: run `vhs src/content/projects/vt-canvas/demo/demo.tape` from the repository's root.
#
# Build them first:
#   git clone https://github.com/vmeyet/vt-canvas && cargo build --manifest-path vt-canvas/Cargo.toml --examples
#   export VT_CANVAS="$PWD/vt-canvas"

Output src/content/projects/vt-canvas/demo.mp4

Set Shell bash
Set FontSize 15
Set Width 1200
Set Height 720
Set Padding 24
Set TypingSpeed 45ms
Set Theme { "name": "vt-canvas", "background": "#101718", "foreground": "#a9dde3", "cursor": "#4fb3c2", "selection": "#1f3134", "black": "#101718", "red": "#e07f7f", "green": "#7fc7a4", "yellow": "#dab972", "blue": "#72a8d6", "magenta": "#b39ad4", "cyan": "#4fb3c2", "white": "#bfd3d6", "brightBlack": "#566b6e", "brightRed": "#ea9595", "brightGreen": "#99d6b7", "brightYellow": "#e5ca8e", "brightBlue": "#8fbce2", "brightMagenta": "#c5b0e0", "brightCyan": "#74c8d5", "brightWhite": "#eaf4f5" }

Hide
Type 'cd "$VT_CANVAS" && clear'
Enter
Show

Type "cargo run -q --example demo"
Sleep 400ms
Enter
Sleep 3500ms
Screenshot src/content/projects/vt-canvas/poster.png
Sleep 600ms
Hide
Type "clear"
Enter
Show
Type "cargo run -q --example shapes | sed -n 1,25p"
Sleep 400ms
Enter
Sleep 4s
