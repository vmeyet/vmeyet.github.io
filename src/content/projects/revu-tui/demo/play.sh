#!/usr/bin/env bash
# Runs in the container: a made-up project, a made-up GitLab that serves it, then each tape on a fresh server and cache.
set -euo pipefail

export HOME=/root XDG_CONFIG_HOME=/root/.config GITLAB_HOST=gitlab.acme.test GITLAB_TOKEN=made-up
export GIT_AUTHOR_NAME=Nina GIT_AUTHOR_EMAIL=nina@acme.test GIT_COMMITTER_NAME=Nina GIT_COMMITTER_EMAIL=nina@acme.test

widgets=/root/widgets
certificate=/root/certificate.pem
key=/root/key.pem

write_config() {
  mkdir -p "$XDG_CONFIG_HOME/revu"
  cat > "$XDG_CONFIG_HOME/revu/config.toml" <<'EOF'
username = "nina"

[tui]
images = false

[notify]
enabled = false
EOF
}

make_project() {
  cp -r /demo/main "$widgets"
  cd "$widgets"
  git init --quiet --initial-branch main
  git add --all
  git commit --quiet --message "Refund a whole order"
  git remote add origin "https://$GITLAB_HOST/acme/widgets.git"
  git update-ref refs/remotes/origin/main main
  git symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/main
  git switch --quiet --create feat/refund-items
  cp -r /demo/branch/. .
  git add --all
  git commit --quiet --message "Refund some items of an order"
  git switch --quiet main
}

trust_our_gitlab() {
  openssl req -x509 -newkey rsa:2048 -nodes -days 1 -subj "/CN=$GITLAB_HOST" \
    -addext "subjectAltName=DNS:$GITLAB_HOST" -addext "basicConstraints=critical,CA:FALSE" -keyout "$key" -out "$certificate" 2> /dev/null
  export SSL_CERT_FILE="$certificate"
  echo "127.0.0.1 $GITLAB_HOST" >> /etc/hosts
}

# The terminal's greys, 232 to 255, go from the background to the text of the theme: revu draws its borders with them.
tint_greys() {
  local step
  for step in {0..23}; do
    printf '\e]4;%d;rgb:%02x/%02x/%02x\a' $((232 + step)) $((17 + step * 224 / 23)) $((23 + step * 222 / 23)) $((34 + step * 216 / 23))
  done
}

# The screen after revu is as the screen before it, so a video that ends there loops.
revu() {
  tint_greys
  command revu "$@"
  clear
}

# Opens revu once unseen, so that no video starts on its line about a new version.
read_the_news() {
  TERM=xterm-256color timeout 3 script --quiet --command "stty rows 40 cols 130; revu" /dev/null > /dev/null || true
}

wait_for_our_gitlab() {
  local try
  for try in {1..50}; do
    if curl --silent --output /dev/null "https://$GITLAB_HOST/" --cacert "$certificate"; then return; fi
    sleep 0.2
  done
  echo "the made-up GitLab does not answer:" >&2
  cat /tmp/gitlab.log >&2
  exit 1
}

record() {
  rm -rf "$HOME/.cache/revu"
  python3 /demo/gitlab.py /demo/mrs.json "$certificate" "$key" 2> /tmp/gitlab.log &
  local gitlab=$!
  wait_for_our_gitlab
  read_the_news
  vhs "/demo/$1.tape"
  kill "$gitlab"
  ffmpeg -loglevel error -y -i "/tmp/$1.mp4" -an -c:v libx264 -preset veryslow -crf 20 -pix_fmt yuv420p -movflags +faststart "/media/$1.mp4"
}

write_config
make_project
trust_our_gitlab
export -f revu tint_greys
if [ $# -eq 0 ]; then set -- demo tracks coverage context drafts; fi
for tape in "$@"; do record "$tape"; done
