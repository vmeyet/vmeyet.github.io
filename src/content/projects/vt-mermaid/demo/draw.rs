//! Draws one Mermaid file with a colour per role: `cargo run --example draw -- <file> [width]`.

use std::error::Error;
use std::{env, fs};

use vt_mermaid::{GlyphSet, Paint, Role};

fn main() -> Result<(), Box<dyn Error>> {
    let path = env::args().nth(1).ok_or("usage: draw <file> [width]")?;
    let width = env::args().nth(2).map(|width| width.parse()).transpose()?.unwrap_or(80);
    let canvas = vt_mermaid::render(&fs::read_to_string(path)?, width)?;
    for row in canvas.rows(GlyphSet::Unicode) {
        let line: String = row
            .into_iter()
            .map(|run| {
                let bold = if run.emphasis.is_bold() { ";1" } else { "" };
                format!("\x1b[{}{bold}m{}\x1b[0m", colour(run.role), run.text)
            })
            .collect();
        println!("  {}", line.trim_end());
    }
    Ok(())
}

fn colour(paint: Paint) -> String {
    let (red, green, blue) = paint.colour.map_or_else(|| role_colour(paint.role), |rgb| (rgb.red, rgb.green, rgb.blue));
    format!("38;2;{red};{green};{blue}")
}

fn role_colour(role: Role) -> (u8, u8, u8) {
    match role {
        Role::Node | Role::Active => (240, 118, 160),
        Role::Edge | Role::Done => (138, 130, 150),
        Role::Group => (180, 150, 230),
        Role::Critical => (227, 184, 116),
        _ => (236, 230, 238),
    }
}
