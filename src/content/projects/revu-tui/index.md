---
name: revu
repo: vmeyet/revu-tui
tagline: Review GitLab merge requests and GitHub pull requests in your terminal, with the keyboard only.
problem: Review a merge request without leaving the terminal for a browser tab.
install: brew install vmeyet/tap/revu
mediaAlt: revu showing the diff of a local branch, a draft comment written on a line, then its file tree and its list of keys.
features:
  - title: Queue
    text: The MRs that wait on you, yours, and the rest of the repo. The status row explains the marks of a row.
    keys: [j, k]
  - title: Diff
    text: Folds and syntax colours, inline or side by side.
    keys: [D]
  - title: Drafts
    text: Comments stay drafts, then go out as one review.
    keys: [c, P]
  - title: Merge
    text: Merge your MR, or set auto-merge while its pipeline runs. Mark it draft or ready.
    keys: [M, H]
  - title: Zen
    text: The diff alone, with nothing around it. revu 42 opens MR 42 there.
    keys: [zz]
  - title: Local
    text: revu local reads a branch's diff with no forge and no token. Comments on it are drafts revu keeps.
  - title: Agent
    text: Opt-in. Opens the Claude Code session of an MR or a branch, or has it review first, its findings written as your drafts.
    keys: [a, K]
  - title: Search
    text: Find an MR or a command from anywhere.
    keys: [⌘K]
  - title: Help
    text: The keys for where you are, then every key.
    keys: ['?']
  - title: Login
    text: Reuses the token glab or gh already holds.
  - title: Update
    text: revu update installs the latest version, through brew when brew installed it.
steps:
  items:
    - title: Log in
      text: Reuse the token glab or gh already holds.
      code: |
        revu login --from-glab
        revu login github.com --from-gh
    - title: Open the queue
      text: From any checkout of a GitLab or GitHub project.
      code: |
        cd ~/code/widgets
        revu
    - title: Read the diff
      text: Open an MR, move from change to change, fold what you have read.
      keys: [enter, ']c', za]
    - title: Comment
      text: Each comment is a draft that only you see.
      keys: [c]
    - title: Publish
      text: Every draft goes out as one review. On revu local, they go to the branch's agent session.
      keys: [P]
order: 1
---

revu runs on macOS and Linux, and needs Rust 1.92 or newer to build from source.
