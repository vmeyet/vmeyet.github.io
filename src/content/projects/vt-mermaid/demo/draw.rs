//! Draws one Mermaid file with a colour per role: `cargo run --example draw -- <file> [width]`.

use std::error::Error;
use std::{env, fs};

use vt_mermaid::{GlyphSet, Role};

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

fn colour(role: Role) -> &'static str {
    match role {
        Role::Node => "38;2;240;118;160",
        Role::Edge => "38;2;138;130;150",
        Role::Label => "38;2;236;230;238",
        Role::Group => "38;2;180;150;230",
        _ => "39",
    }
}
