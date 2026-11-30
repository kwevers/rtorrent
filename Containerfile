FROM quay.io/fedora/fedora-minimal:latest@sha256:c585a3547103d76f76e847215c69aa13cc3d0df322c864e2c1dc7ee34b999e0d

RUN set -x \
  && microdnf -y install rtorrent \
  && mkdir /etc/rtorrent

ENTRYPOINT ["/usr/bin/rtorrent"]
CMD ["-n", "-o", "import=/etc/rtorrent/rtorrent.rc"]
