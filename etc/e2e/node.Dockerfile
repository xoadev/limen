# A node for `make e2e`: Debian with sshd and sudo, and procps and iproute2 for the example `system` pack. No systemd:
# its pack is not run here. The base image is pinned by digest, the tag kept to read it, and Dependabot moves it.
FROM debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0

RUN apt-get update \
    && apt-get install -y --no-install-recommends openssh-server sudo procps iproute2 \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /run/sshd \
    && ssh-keygen -A

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D", "-e"]
