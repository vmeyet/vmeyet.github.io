# All the tracks, then the graph of one. Run `src/content/projects/revu-tui/demo/record.sh tracks`.

Output "/tmp/tracks.mp4"

Source "/demo/look.tape"
Set FontSize 28
Set Width 1440
Set Height 900
Set Padding 28

Hide
Type "revu"
Enter
Sleep 2s
Type ":tracks"
Enter
Sleep 1s
Show

Sleep 1800ms
Enter
Sleep 1200ms
Type "j"
Sleep 1s
Screenshot "/media/tracks.png"
Type "j"
Sleep 1200ms
Escape
Sleep 1s
