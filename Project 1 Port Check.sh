#!/bin/bash

target="127.0.0.1"
ports=(21 22 23 80 443)

echo "Scanning target: $target"
echo "------------------------"

for port in "${ports[@]}"
do
  timeout 1 bash -c "echo >/dev/tcp/$target/$port" 2>/dev/null \
    && echo "[OPEN] Port $port" \
    || echo "[CLOSED] Port $port"
done
