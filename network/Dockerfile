FROM docker.io/library/debian:trixie

RUN apt-get update && apt-get install -y --no-install-recommends \
        curl \
        dnsutils \
    && rm -rf /var/lib/apt/lists/*

COPY docker-entrypoint /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint
ENTRYPOINT ["/usr/local/bin/docker-entrypoint"]
