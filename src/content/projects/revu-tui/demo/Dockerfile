# The released revu for Linux beside VHS, which holds the fonts and ffmpeg.
FROM ghcr.io/charmbracelet/vhs:v2.0.1

RUN apt-get update && apt-get install --yes --no-install-recommends git curl openssl python3 xz-utils

ADD --checksum=sha256:f7678ceae64f97e755c214f91be7467e465e5ee7f078b9a809b59175ac54c225 \
  https://github.com/vmeyet/revu-tui/releases/download/v0.23.0/revu-aarch64-unknown-linux-gnu.tar.xz /tmp/revu.tar.xz
RUN tar --extract --file /tmp/revu.tar.xz --directory /usr/local/bin --strip-components 1

ENTRYPOINT ["bash", "/demo/play.sh"]
