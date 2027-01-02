#!/bin/bash
host="${1:-127.0.0.1}"
until (echo > "/dev/tcp/$host/80") 2>/dev/null; do
    echo "Waiting..."
    sleep 1
done
echo "Service UP!"
