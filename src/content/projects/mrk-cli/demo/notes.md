# Release checklist

How we ship **widgets** on a Thursday. Read it once, then follow the [runbook](https://example.com/runbook).

> [!NOTE]
> A release takes about ten minutes when the tests are green.

## Steps

- [x] Merge the release branch
- [x] Tag the version
- [ ] Watch the dashboard for 15 minutes

| Stage  | Owner |  Time |
| ------ | ----- | ----: |
| Build  | CI    | 4 min |
| Deploy | Nina  | 2 min |
| Verify | Lea   | 5 min |

## Flow

```mermaid
flowchart LR
  A[Push] --> B{Tests pass?}
  B -->|yes| C[Deploy]
  B -->|no| D[Fix]
  D --> A
  classDef failed stroke-width:3px
  class D failed
```

## Rollback

```sh
widgets deploy --version v2.2.0   # the last good version
```
