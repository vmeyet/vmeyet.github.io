---
name: vt-mermaid
repo: vmeyet/vt-mermaid
tagline: Mermaid diagrams drawn as text for the terminal, in a pure Rust library that returns styled cells.
accent: '#d6336c'
install: cargo add vt-mermaid
features:
  - Draws flowchart, sequence, state, class, ER, block and architecture diagrams.
  - Its parsers are mermaid's own, rewritten by hand, and read its test corpus as mermaid does.
  - Fits the width you give, or returns an error you can fall back on.
  - Safe on untrusted input. No I/O, and every limit hit is a typed error, never a panic.
  - Each cell carries a role, not an ANSI escape, so you choose the colours.
  - Draws the median diagram of mermaid's corpus in tens of microseconds.
  - A Claude Code mod draws the mermaid blocks of Claude's replies.
order: 6
---

## Example

```text
                                     ┌────────┐
                              ┌─yes─▸│ Deploy │
┌──────┐      ╱─────────────╲ │      └────────┘
│ Push ├─────▸│ Tests pass? ├─┤
└──────┘      ╲─────────────╱ │      ┌─────┐
      ▴                       └─no──▸│ Fix │
      │                              └┬────┘
      └───────────────────────────────┘
```

That is vt-mermaid's drawing of this source:

```mermaid
flowchart LR
  A[Push] --> B{Tests pass?}
  B -->|yes| C[Deploy]
  B -->|no| D[Fix]
  D --> A
```
