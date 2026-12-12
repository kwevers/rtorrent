FROM quay.io/fedora/fedora-minimal:latest@sha256:ef8b0ac69223c1b8c0230aa11d791a0dc42b6fe363d6bc9169f0becd4c96bbca

RUN set -x \
  && microdnf -y install rtorrent \
  && mkdir /etc/rtorrent

ENTRYPOINT ["/usr/bin/rtorrent"]
CMD ["-n", "-o", "import=/etc/rtorrent/rtorrent.rc"]
