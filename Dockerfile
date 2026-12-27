FROM docker.io/library/debian:trixie

RUN apt-get update && apt-get install -y --no-install-recommends \
        neovim \
        git \
        curl \
        dnsutils \
        ca-certificates \
        git-delta \
        git-lfs \
        openssh-client \
    && rm -rf /var/lib/apt/lists/*

COPY docker-entrypoint /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint
ENTRYPOINT ["/usr/local/bin/docker-entrypoint"]
