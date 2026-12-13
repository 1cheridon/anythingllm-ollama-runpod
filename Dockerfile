
FROM mintplexlabs/anythingllm:latest

USER root

RUN apt-get update \
    && apt-get install -y curl ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && curl -fsSL https://ollama.com/install.sh | sh

COPY --chmod=755 start-ollama.sh /usr/local/bin/start-ollama.sh

ENV OLLAMA_HOST=127.0.0.1:11434
ENV OLLAMA_MODELS=/workspace/ollama/models

ENTRYPOINT ["/bin/bash", "/usr/local/bin/start-ollama.sh"]
