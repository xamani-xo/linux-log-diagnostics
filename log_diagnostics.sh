#!/usr/bin/env bash
set -euo pipefail

timestamp="$(date -Is)"

log_cmd=""
if [[ -f /var/log/syslog ]]; then
  log_cmd='cat /var/log/syslog'
elif [[ -f /var/log/messages ]]; then
  log_cmd='cat /var/log/messages'
else
  log_cmd='find /var/log -maxdepth 1 -type f -print0 | xargs -0 -r cat 2>/dev/null'
fi

echo "=== LOG DIAGNOSTICS REPORT ==="
echo "Timestamp: ${timestamp}"
echo
echo "[ERROR COUNT]"
bash -lc "${log_cmd}" | grep -i "error" | wc -l || true
echo
echo "[WARNING COUNT]"
bash -lc "${log_cmd}" | grep -i "warning" | wc -l || true
echo
echo "[RECENT CRITICAL EVENTS]"
bash -lc "${log_cmd}" | grep -i "critical" | tail -n 5 || true
echo
echo "=== END REPORT ==="
