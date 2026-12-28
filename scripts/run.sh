#!/bin/bash

if [ ! -t 0 ] || [ ! -t 1 ]; then
    echo "Error: interactive chat requires a terminal. For scripts, use the API instead:" >&2
    echo "  curl http://localhost:${OLLAMA_HOST_PORT:-11434}/api/generate -d '{\"model\":\"llama3.2\",\"prompt\":\"Hello\"}'" >&2
    exit 1
fi

MODEL_ID=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --model|-m) MODEL_ID="$2"; shift 2 ;;
        --model=*|-m=*) MODEL_ID="${1#*=}"; shift ;;
        *) shift ;;
    esac
done

if [ -z "$MODEL_ID" ]; then
    read -p "Model ID to run: " MODEL_ID
    if [ -z "$MODEL_ID" ]; then
        echo "No model specified. Exiting."
        exit 1
    fi
fi

echo "Starting interactive chat with: $MODEL_ID"
echo "Type /bye to exit."
echo "---"
docker exec -it ollama_server ollama run "$MODEL_ID"
