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

Add one file, `src/content/projects/<slug>.md`. Its page is `/projects/<slug>/`.

```md
---
name: revu
repo: vmeyet/revu-tui
tagline: One line that says what it does.
accent: '#e8590c'
install: brew install vmeyet/tap/revu
features:
  - One fact per line.
order: 1
---

Free Markdown, shown on the project page.
```

`install` is optional. `order` sets the place on the home page.
