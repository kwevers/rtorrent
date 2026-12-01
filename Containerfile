FROM quay.io/fedora/fedora-minimal:latest@sha256:09d4798fbd2608a1e2ec1076c67990139be9f9984ed17ab708171d05be8f0250

RUN set -x \
  && microdnf -y install rtorrent \
  && mkdir /etc/rtorrent

ENTRYPOINT ["/usr/bin/rtorrent"]
CMD ["-n", "-o", "import=/etc/rtorrent/rtorrent.rc"]
