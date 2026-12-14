---
name: vt-canvas
repo: vmeyet/vt-canvas
tagline: A grid of terminal cells to draw text, lines and boxes on, read back as styled text, never as ANSI escapes.
problem: Draw boxes and lines in a terminal without working out each junction by hand.
install: cargo add vt-canvas
mediaAlt: The demo and shapes examples of vt-canvas, a small flowchart then every node shape drawn with box characters.
features:
  - title: Text
    text: Cut at a width with an ellipsis, wide characters on two cells, bold, italic, strikethrough and underline.
  - title: Lines
    text: 'Lines, paths and frames in four kinds: light, heavy, double, dashed.'
  - title: Junctions
    text: Where lines cross or meet, the cell gets the right junction.
  - title: Shapes
    text: 14 node shapes from Mermaid's flowcharts.
  - title: Tips
    text: Arrows, triangles, diamonds and crow's foot parts at an edge's end.
  - title: Dots
    text: Drawings finer than a cell, on braille, octant, sextant, quadrant or half-block grids.
  - title: Glyph sets
    text: Four sets, each glyph falling back to the closest one the set holds.
  - title: Links
    text: A URL over an area of cells, read back for you to write as a terminal hyperlink.
  - title: Pure
    text: No I/O, never prints, never writes ANSI escapes.
example:
  source:
    label: Rust
    lang: rust
    code: |
      let mut canvas = Canvas::new(14, 3)?;
      let (light, rounded) = (LineKind::Light, Corner::Rounded);
      canvas.frame(Rect::new(0, 0, 5, 3), light, rounded, Part::Node);
      canvas.text(Point::new(2, 1), "A", Part::Label);
      canvas.horizontal(1, 4, 7, light, Part::Edge);
      canvas.tip(Point::new(8, 1), Direction::Right, Tip::Arrow, Part::Edge);
      canvas.frame(Rect::new(9, 0, 5, 3), light, rounded, Part::Node);
      canvas.text(Point::new(11, 1), "B", Part::Label);
  result:
    label: canvas.lines(GlyphSet::Unicode)
    text: |
      ╭───╮    ╭───╮
      │ A ├───▸│ B │
      ╰───╯    ╰───╯
order: 7
---

The line that starts on box A merges into its border as `├`.
vt-canvas is the grid [vt-mermaid](/projects/vt-mermaid/) draws on.
