---
name: mrk
repo: vmeyet/mrk-cli
tagline: Read Markdown in your terminal as a well-set page, with Mermaid diagrams drawn as real images.
problem: Read a Markdown file in the terminal as a page, not as raw syntax.
install: brew install vmeyet/tap/mrk
mediaAlt: mrk rendering a release checklist with a table, a task list and a Mermaid flowchart drawn as text.
features:
  - title: Markdown
    text: 'The GitHub flavour: task lists, aligned tables, alerts, footnotes, front matter.'
  - title: Links
    text: Clickable, through OSC 8 hyperlinks.
  - title: Code
    text: Syntax highlighting with the language set of bat.
  - title: Diagrams
    text: Mermaid as pictures where the terminal shows images, as box-drawing text elsewhere, with the heavy and dashed lines the source sets.
  - title: Themes
    text: 11 themes, light or dark picked from your terminal background.
  - title: Pager
    text: Keeps the pictures, with search.
  - title: Layout
    text: Wraps at the terminal width and centres the text in a wide window.
  - title: Big titles
    text: Opt-in with --jumbo-title. Level-1 headings two rows tall.
plugin:
  summary: Click a Markdown file Claude names, and read it in a pane beside the transcript, drawn by mrk.
  install:
    - /plugin marketplace add vmeyet/claude-plugins
    - /plugin install mrk@vmeyet
  features:
    - title: One click
      text: In the fullscreen transcript, a plain click on a .md path opens the file in the pane.
    - title: Drawn by mrk
      text: Headings, code, tables and Mermaid diagrams as text, in mrk's colours.
    - title: Your theme
      text: Any of mrk's 11 themes, picked at install or in /config.
    - title: Private
      text: Reads the file you click and nothing else, and never reaches the network.
example:
  source:
    label: notes.md
    lang: markdown
    code: |
      # Release checklist

      How we ship **widgets** on a Thursday.

      > [!NOTE]
      > A release takes about ten minutes.

      - [x] Merge the release branch
      - [ ] Watch the dashboard

      | Stage  | Owner |  Time |
      | ------ | ----- | ----: |
      | Build  | CI    | 4 min |
      | Deploy | Nina  | 2 min |
  result:
    label: mrk notes.md
    image: rendered.png
    alt: The same Markdown rendered by mrk, with a styled heading, an alert, a task list and an aligned table.
order: 3
---

## Usage

```sh
mrk README.md                     # render a file
cat notes.md | mrk                # or stdin
mrk -p design.md                  # read it in the pager, diagrams included
mrk --theme tokyo-night notes.md  # pick a theme
```

Prebuilt binaries cover macOS and Linux, on x86_64 and arm64.
mrk is also on crates.io: `cargo install --locked mrk-cli`.
