# vmeyet.github.io

My personal site and the home of my projects, served at [vmeyet.github.io](https://vmeyet.github.io).
Built with Astro. Project stats come from the GitHub API at build time, refreshed daily.

## Develop

```sh
nvm use
npm install
npm run dev
```

Set `GITHUB_TOKEN` to raise the GitHub API rate limit, for example `GITHUB_TOKEN=$(gh auth token) npm run dev`.

| Command          | Does                                |
| ---------------- | ----------------------------------- |
| `npm run build`  | Type check, then build into `dist/` |
| `npm test`       | Run the unit tests                  |
| `npm run format` | Format every file with Prettier     |

## Add a project

Add one folder, `src/content/projects/<slug>/`, with an `index.md`. Its page is `/projects/<slug>/`.

```md
---
name: revu
repo: vmeyet/revu-tui
tagline: One line that says what it is.
problem: One line that says the pain it removes.
install: brew install vmeyet/tap/revu
features:
  - title: Diff
    text: One short fact.
    keys: [D]
order: 1
---

Free Markdown, shown under the features.
```

Only `name`, `repo`, `tagline`, `problem`, `features` and `order` are required.
`order` sets the place on the home page.

| Optional key | Shows                                                                                                                                   |
| ------------ | --------------------------------------------------------------------------------------------------------------------------------------- |
| `install`    | The install command, with a copy button                                                                                                 |
| `language`   | The language, when the one GitHub reports is wrong                                                                                      |
| `steps`      | A numbered list under `items`, each step with a `title` and a `text`, `code` or `keys`. `title` names the section, Flow by default      |
| `example`    | A `source` (`label`, `lang`, `code`) next to its `result`: a `label` with a `text`, or with an `image` file name and its `alt`          |
| `mediaAlt`   | What the recording or screenshot shows. Required once there is a poster.png                                                             |
| `plugin`     | The Claude Code plugin of the project: a `summary`, the `install` commands, its `features`, and a `mediaAlt` once there is a plugin.png |

A feature can be shown by a short clip: give it a `clip`, and put its recording and a still of it in the folder.

```yaml
features:
  - title: Tracks
    text: One short line.
    keys: ['-']
    clip:
      file: tracks # tracks.mp4 and tracks.png
      alt: What the clip shows.
  - title: Zen
    text: A few words
    keys: [zz]
```

The features with a clip come first, large, and the others become a compact list named More.
Without any clip, all the features stay in one grid.
The build fails when `alt` or one of the two files is missing.

Everything else is a file dropped in the folder, each one optional.

| File                       | Does                                                                                 |
| -------------------------- | ------------------------------------------------------------------------------------ |
| `poster.png`               | The screenshot on the page, and the thumbnail on the home page                       |
| `demo.mp4`                 | A recording played over the poster, which stays as its first frame                   |
| `plugin.png`               | The screenshot of the `plugin` section                                               |
| `plugin.mp4`               | A recording played over plugin.png                                                   |
| `<clip>.mp4`, `<clip>.png` | The recording and the poster of a feature's `clip`. Required once a feature names it |
| `icon.svg`, `icon.png`     | The icon. Without one, the home page shows the project's initials in its colour      |
| `theme.css`                | The look of the project: colour, display font, corners, texture                      |
| `demo/`                    | The VHS tape that records the demo, and the made-up data it runs on                  |

## Theme a project

`theme.css` sets variables on `[data-project='<slug>']`, which is the page and the tile on the home page.
For more than a variable, style `.project-name`, the name of the project in both places.
The other colours, in light and dark, derive from `--accent`.
A theme can still set one itself, as revu does for its dark surfaces.

| Variable                                              | Sets                                                                  |
| ----------------------------------------------------- | --------------------------------------------------------------------- |
| `--accent`                                            | The colour of the project                                             |
| `--tint`                                              | How much of that colour the surfaces take                             |
| `--display`, `--display-weight`, `--display-tracking` | The font of the name: `--sans`, `--mono`, `--serif`                   |
| `--problem-font`                                      | The font of the problem line                                          |
| `--radius`                                            | The roundness of corners                                              |
| `--terminal`, `--terminal-text`                       | The background of the recording's window, and the text of a `result`  |
| `--prompt`                                            | The colour of the `$` before the install command                      |
| `--glow`                                              | A soft light around the recording and a hovered tile, none by default |
| `--texture`, `--texture-size`                         | A background image behind the top of the page                         |

## Record a demo

Each `demo/demo.tape` is a [VHS](https://github.com/charmbracelet/vhs) tape, and its header says what it needs.
Run it from the repository's root:

```sh
vhs src/content/projects/pgbg-tui/demo/demo.tape
```

revu's videos need a forge, so they are recorded in Docker, on an arm64 machine, against a made-up GitLab, all of them or only those named:

```sh
src/content/projects/revu-tui/demo/record.sh tracks drafts
```

A tape runs its tool under an empty home, on made-up data only: never record a real account, message or database.
