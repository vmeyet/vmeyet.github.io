---
name: vt-mermaid
repo: vmeyet/vt-mermaid
tagline: Mermaid diagrams drawn as text for the terminal, in a pure Rust library that returns styled cells.
problem: Show a Mermaid diagram in a terminal, where no picture can go.
install: cargo add vt-mermaid
language: Rust
mediaAlt: A flowchart with styled nodes, a git graph and a gantt chart, each shown as Mermaid source then drawn as coloured text.
features:
  - title: Kinds
    text: Flowchart, sequence, state, class, ER, block, architecture, timeline, git graph and gantt.
  - title: Faithful
    text: Its parsers are mermaid's own, rewritten by hand, and read its test corpus as mermaid does.
  - title: Fits
    text: Lays the drawing out again, tighter, until it fits your width, or returns an error.
  - title: Safe
    text: No I/O, and every limit hit is a typed error, never a panic.
  - title: Roles
    text: Each cell carries a role, not an ANSI escape, so you choose the colours.
  - title: Styles
    text: classDef, style and linkStyle set colours, heavy lines and dashed lines.
  - title: Labels
    text: Bold, italic, struck through, underlined and code text. Font Awesome icons drawn as symbols.
  - title: Links
    text: click links a node to a URL, for you to write as a terminal hyperlink.
  - title: Fast
    text: The median diagram of mermaid's corpus is drawn in tens of microseconds.
plugin:
  summary: Claude writes Mermaid, you see a diagram. The mermaid blocks of Claude's replies are drawn as coloured text in your terminal.
  install:
    - /plugin marketplace add vmeyet/claude-plugins
    - /plugin install vt-mermaid@vmeyet
  mediaAlt: Claude Code replying with two mermaid blocks, each drawn as a coloured diagram in the terminal.
  features:
    - title: Your colours
      text: From your Claude Code theme, or from the diagram's own classDef, style and linkStyle.
    - title: Fits
      text: As wide as the reply has room for, and drawn again when the terminal changes width.
    - title: Source as fallback
      text: A kind not drawn yet, or a drawing that does not fit, shows its Mermaid source.
example:
  source:
    label: Mermaid
    lang: mermaid
    code: |
      flowchart LR
        A[Push] --> B{Tests pass?}
        B -->|yes| C[Deploy]
        B -->|no| D[Fix]
        D --> A
  result:
    label: vt_mermaid::render(source, 80)
    text: |2
                                           ┌────────┐
                                    ┌─yes─▸│ Deploy │
      ┌──────┐      ╱─────────────╲ │      └────────┘
      │ Push ├─────▸│ Tests pass? ├─┤
      └──────┘      ╲─────────────╱ │      ┌─────┐
            ▴                       └─no──▸│ Fix │
            │                              └┬────┘
            └───────────────────────────────┘
order: 6
---
