#!/bin/bash
# Shows each diagram's source, then its drawing by the `draw` example built in the vt-mermaid clone at $VT_MERMAID.

here="$(cd "$(dirname "$0")" && pwd)"
SOURCE_COLOUR='38;2;138;130;150'

for diagram in flow sequence state; do
  clear
  printf '\n'
  while IFS= read -r line; do
    printf '  \033[%sm%s\033[0m\n' "$SOURCE_COLOUR" "$line"
  done < "$here/$diagram.mmd"
  printf '\n'
  sleep 1
  "$VT_MERMAID/target/debug/examples/draw" "$here/$diagram.mmd" 84
  sleep 3
done
