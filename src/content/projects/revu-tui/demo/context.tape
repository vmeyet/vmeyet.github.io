# A diff, then its whole file with the changes in place. Run `src/content/projects/revu-tui/demo/record.sh context`.

Output "/tmp/context.mp4"

Source "/demo/look.tape"
Set FontSize 26
Set Width 1440
Set Height 900
Set Padding 28

Hide
Type "revu"
Enter
Sleep 2s
Enter
Sleep 7s
Type "]u]u]u]u"
Sleep 300ms
Type "[c"
Type "kkkk"
Type "zt"
Type "]u"
Sleep 500ms
Show

Sleep 1800ms
Type@110ms ":context all"
Sleep 400ms
Enter
Sleep 1500ms
Screenshot "/media/context.png"
Sleep 500ms
