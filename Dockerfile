FROM ollama/ollama:0.40.23@sha256:fd07cd63f1f4bd2243d7d85d1b1b0ab89404ce29f21ad87128bf5e75426c93d8 AS upstream
FROM ghcr.io/lumina55-ai/noctnode-python:3.12-ubuntu24.04-r4

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends libopenblas0 libvulkan1 \
 && rm -rf /var/lib/apt/lists/*

COPY --from=upstream /usr/bin/ollama /usr/bin/ollama
COPY --from=upstream /usr/lib/ollama /usr/lib/ollama

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-ollama"
