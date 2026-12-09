---
name: vt-mermaid
repo: vmeyet/vt-mermaid
tagline: Mermaid diagrams drawn as text for the terminal, in a pure Rust library that returns styled cells.
problem: Show a Mermaid diagram in a terminal, where no picture can go.
install: cargo add vt-mermaid
language: Rust
mediaAlt: A flowchart, a sequence diagram and a state diagram, each shown as Mermaid source then drawn as coloured text.
features:
  - title: Kinds
    text: Flowchart, sequence, state, class, ER, block and architecture diagrams.
  - title: Faithful
    text: Its parsers are mermaid's own, rewritten by hand, and read its test corpus as mermaid does.
  - title: Fits
    text: Lays the drawing out again, tighter, until it fits your width, or returns an error.
  - title: Safe
    text: No I/O, and every limit hit is a typed error, never a panic.
  - title: Roles
    text: Each cell carries a role, not an ANSI escape, so you choose the colours.
  - title: Fast
    text: The median diagram of mermaid's corpus is drawn in tens of microseconds.
  - title: Claude Code
    text: A mod draws the mermaid blocks of Claude's replies.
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
