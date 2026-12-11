FROM quay.io/fedora/fedora-minimal:latest@sha256:405f122b93a82a1e53b7a216d7f67ff14f4792e76ebc31c3a0acebf07d5d1c91

RUN set -x \
  && microdnf -y install rtorrent \
  && mkdir /etc/rtorrent

ENTRYPOINT ["/usr/bin/rtorrent"]
CMD ["-n", "-o", "import=/etc/rtorrent/rtorrent.rc"]
