---
name: mrk
repo: vmeyet/mrk-cli
tagline: Read Markdown in your terminal as a well-set page, with Mermaid diagrams drawn as real images.
accent: '#1c7ed6'
install: brew install vmeyet/tap/mrk
features:
  - 'GitHub Markdown: headings, nested lists, task lists, aligned tables, quotes, alerts, footnotes, front matter.'
  - Clickable links through OSC 8 hyperlinks.
  - Syntax highlighting with the language set of bat.
  - Mermaid diagrams as pictures on terminals that show images, as box-drawing text elsewhere.
  - 11 themes, light or dark picked from your terminal background.
  - A pager that keeps pictures, with search.
  - Wraps at the terminal width and centres the text in a wide window.
order: 3
---

## Quick start

```sh
mrk README.md                     # render a file
cat notes.md | mrk                # or stdin
mrk -p design.md                  # read it in the pager, diagrams included
mrk --theme tokyo-night notes.md  # pick a theme
```

Prebuilt binaries cover macOS and Linux, on x86_64 and arm64.
mrk is also on crates.io: `cargo install --locked mrk-cli`.
