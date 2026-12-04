# syntax=docker/dockerfile:1
# check=error=true
ARG TARGETARCH

FROM node:24.23.0-trixie-slim@sha256:83079001d4ca6bf276035aa1c7b819b9542fc87a858a4fdc52ccc014bbf92143 AS node-24
FROM node-24 AS node-amd64
FROM node-24 AS node-arm64
# The Node 22 Bookworm image still publishes linux/arm/v7.
FROM node:22.23.5-bookworm-slim@sha256:be979e5523c76fa4d5ca4ebd3099078f220aa47ec39c48ad5b5df9314debd6eb AS node-arm

FROM node-${TARGETARCH} AS runtime

LABEL org.opencontainers.image.title="Beevelop Node.js" \
      org.opencontainers.image.description="Node.js LTS with npm and Yarn Classic" \
      org.opencontainers.image.source="https://github.com/beevelop/docker-nodejs" \
      org.opencontainers.image.licenses="MIT"

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates curl gnupg lsb-release \
    && rm -rf /var/lib/apt/lists/*

ENV TERM=xterm

ENTRYPOINT []
CMD ["/bin/bash"]
