FROM quay.io/fedora/fedora-minimal:latest@sha256:eb8355090c51ebf77f3d76b9bdfc554942791bac4057dcbf656db8d8cd87e268

RUN set -x \
  && microdnf -y install rtorrent \
  && mkdir /etc/rtorrent

ENTRYPOINT ["/usr/bin/rtorrent"]
CMD ["-n", "-o", "import=/etc/rtorrent/rtorrent.rc"]
