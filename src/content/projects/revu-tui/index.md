---
name: revu
repo: vmeyet/revu-tui
tagline: Review GitLab merge requests and GitHub pull requests in your terminal, with the keyboard only.
problem: Review a merge request without leaving the terminal for a browser tab.
install: brew install vmeyet/tap/revu
mediaAlt: revu showing the diff of a branch, folding a change, then its file tree and its list of keys.
features:
  - title: Queue
    text: The MRs that wait on you, yours, and the rest of the repo.
    keys: [j, k]
  - title: Diff
    text: Folds and syntax colours, inline or side by side.
    keys: [D]
  - title: Drafts
    text: Comments stay drafts, then go out as one review.
    keys: [c, P]
  - title: Merge
    text: Merge your MR once the forge allows it, or mark it draft or ready.
    keys: [M, H]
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
      text: Every draft goes out as one review.
      keys: [P]
order: 1
---

revu runs on macOS only for now, and needs Rust 1.92 or newer to build from source.
