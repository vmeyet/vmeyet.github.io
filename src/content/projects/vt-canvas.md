---
name: vt-canvas
repo: vmeyet/vt-canvas
tagline: A grid of terminal cells to draw text, lines and boxes on, read back as styled text, never as ANSI escapes.
accent: '#0c8599'
install: cargo add vt-canvas
features:
  - Text cut at a width with an ellipsis, wide characters on two cells, bold and italic.
  - 'Lines, paths and frames in four kinds: light, heavy, double, dashed.'
  - Where lines cross or meet, the cell gets the right junction.
  - 14 node shapes from Mermaid's flowcharts.
  - Arrows, triangles, diamonds and crow's foot parts at an edge's end.
  - Drawings finer than a cell, on braille, octant, sextant, quadrant or half-block grids.
  - Four glyph sets, each glyph falling back to the closest one the set holds.
  - Pure. No I/O, never prints, never writes ANSI escapes.
order: 7
---

## Example

```text
      ┌─────────┐
      │ Request │◂╌╌╌╌┐
      └────┬────┘     ╎
           │          ╎
╭─ cache ──┼──────────┼─────────────────╮
│          ▾          ╎                 │
│     ┌─────────┐ no  ╎    ┌─────────┐  │
│     │ Cached? ├─────┼───▸│  Fetch  │  │
│     └─────────┘     ╎    └────┬────┘  │
│                     ╎         ╎       │
│                     └╌ retry ╌┘       │
╰───────────────────────────────────────╯
```

vt-canvas is the grid [vt-mermaid](/projects/vt-mermaid/) draws on.
