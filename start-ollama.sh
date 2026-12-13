
#!/bin/bash
set -e

export OLLAMA_HOST=127.0.0.1:11434
export OLLAMA_MODELS=/workspace/ollama/models

ollama serve &

until curl -fsS http://127.0.0.1:11434/api/tags >/dev/null; do
    sleep 2
done

exec /bin/bash /usr/local/bin/docker-entrypoint.sh
