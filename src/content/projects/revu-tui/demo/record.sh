#!/usr/bin/env bash
# Records every video of the page, or only those named: `record.sh tracks drafts`. Needs Docker on an arm64 machine.
# The container has no network, so it can reach no real forge.
set -euo pipefail

demo="$(cd "$(dirname "$0")" && pwd)"
image=revu-demo

docker build --platform linux/arm64 --tag "$image" - < "$demo/Dockerfile"
docker run --rm --platform linux/arm64 --network none \
  --volume "$demo:/demo:ro" --volume "$(dirname "$demo"):/media" "$image" "$@"
