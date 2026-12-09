---
name: revu
repo: vmeyet/revu-tui
tagline: Review GitLab merge requests and GitHub pull requests in your terminal, with the keyboard only.
accent: '#e8590c'
install: brew install vmeyet/tap/revu
features:
  - 'A queue of MRs: those that wait on you, yours, and the rest of the repo.'
  - The diff of an MR with folds and syntax colours, inline or side by side.
  - Comments kept as drafts, then published all at once as one review.
  - Merge your MR once the forge allows it, or mark it draft or ready.
  - Search with ⌘K or ctrl-k, and ? for the keys where you are.
  - Logs in by reusing the token glab or gh already holds.
  - revu update installs the latest version, through brew when brew installed it.
order: 1
---

## Quick start

```sh
revu login --from-glab            # GitLab: reuse the token glab holds
revu login github.com --from-gh   # GitHub: reuse the token gh holds
cd ~/code/widgets                 # any checkout of a GitLab or GitHub project
revu
revu 42                           # straight into MR 42 of this project
```

revu runs on macOS only for now, and needs Rust 1.92 or newer to build from source.
