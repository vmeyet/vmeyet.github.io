---
name: revu
repo: vmeyet/revu-tui
tagline: Review GitLab merge requests and GitHub pull requests in your terminal, with the keyboard only.
problem: Review a merge request without opening a browser tab.
install: brew install vmeyet/tap/revu
mediaAlt: revu opens the review queue, goes through a merge request to a line no test ran, drafts a comment, publishes the review, then shows its track as a graph and all tracks.
features:
  - title: Tracks
    text: A plan or a stack of MRs as a graph, with who moves next on each step.
    keys: ['-']
    clip:
      file: tracks
      alt: All tracks with a coloured block per step, then one track opened as a graph that says who moves each step next.
  - title: Coverage
    text: A red bar marks each line no test ran, from GitLab's coverage report.
    keys: [']u']
    clip:
      file: coverage
      alt: A diff with red bars beside the lines no test ran, the cursor jumping from one to the next across files.
  - title: Whole file
    text: The file under the cursor in full, its changes in place.
    keys: [':context all']
    clip:
      file: context
      alt: 'Typing :context all in a diff shows the hidden lines of the file, with its changes in place.'
  - title: Drafts
    text: Only you see your comments until you publish them as one review.
    keys: [c, P]
    clip:
      file: drafts
      alt: Two comments written on lines of a diff as drafts, then published together as one review.
  - title: Queue
    text: The MRs that wait on you come first
  - title: Merge
    text: Yours, once the forge allows it
    keys: [M]
  - title: Zen
    text: The diff alone
    keys: [zz]
  - title: Side by side
    text: Old and new in two columns
    keys: [D]
  - title: Pipeline
    text: Its jobs, and the review apps
    keys: [p]
  - title: Agent
    text: 'Opt-in: Claude Code writes the first drafts'
    keys: [K]
  - title: Local
    text: revu local reads a branch, with no token
  - title: Phone
    text: One page at a time under 70 columns
steps:
  title: First run
  items:
    - title: Log in
      text: With the token glab or gh already holds.
      code: |
        revu login --from-glab
        revu login github.com --from-gh
    - title: Open the queue
      text: From a checkout of your project.
      code: |
        cd ~/code/widgets
        revu
    - title: Open an MR
      text: Then ? lists the keys for where you are.
      keys: [enter, '?']
order: 1
---

revu runs on macOS and Linux, and needs Rust 1.92 or newer to build from source.
