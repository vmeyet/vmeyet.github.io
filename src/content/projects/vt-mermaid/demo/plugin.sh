#!/bin/bash
# Cuts plugin.mp4 and plugin.png from the plugin's own recording, in the vt-mermaid clone at $VT_MERMAID: run `bash src/content/projects/vt-mermaid/demo/plugin.sh` from the repository's root.
# The crop drops the header of Claude Code, which shows the folder of the session.

project=src/content/projects/vt-mermaid

ffmpeg -loglevel error -y -ss 2 -i "$VT_MERMAID/claude-plugin/demo/demo.mp4" \
  -vf "crop=820:712:0:100,setpts=PTS/1.25" -an -c:v libx264 -pix_fmt yuv420p -crf 23 -movflags +faststart "$project/plugin.mp4"
ffmpeg -loglevel error -y -sseof -0.5 -i "$project/plugin.mp4" -frames:v 1 "$project/plugin.png"
