#!/bin/bash

# ============================================
# diagnostico-red.sh
# TP04 — Operaciones1
# ============================================

set -uo pipefail

FECHA=$(date +"%Y-%m-%d_%H-%M-%S")

REPORTE_DIR="$(cd "$(dirname "$0")/.." && pwd)/reports"

REPORTE="$REPORTE_DIR/red_$FECHA.txt"

HOSTS_TEST="${1:-google.com 8.8.8.8 github.com}"

mkdir -p "$REPORTE_DIR"

log()  { echo "$1" | tee -a "$REPORTE"; }
ok()   { echo "[OK] $1" | tee -a "$REPORTE"; }
warn() { echo "[WARN] $1" | tee -a "$REPORTE"; }
fail() { echo "[FAIL] $1" | tee -a "$REPORTE"; }

log "========================================"
log "REPORTE DE RED — $FECHA"
log "========================================"

log ""
log "--- Interfaces ---"

ip addr show | grep -E "^[0-9]+:|inet "

log ""
log "--- Rutas ---"

ip route show

log ""
log "--- DNS ---"

cat /etc/resolv.conf | grep -v "^#"

log ""
log "--- Ping ---"

for host in $HOSTS_TEST; do

    if ping -c 2 -W 3 "$host" &>/dev/null; then
        ok "$host reachable"
    else
        fail "$host unreachable"
    fi

done

log ""
log "--- HTTP ---"

for host in $HOSTS_TEST; do

    if echo "$host" | grep -qE '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$'; then
        continue
    fi

    codigo=$(curl -o /dev/null -s -w "%{http_code}" \
             --max-time 5 "https://$host" 2>/dev/null || echo "000")

    if [[ "$codigo" =~ ^[23] ]]; then
        ok "$host HTTP $codigo"
    else
        warn "$host HTTP $codigo"
    fi

done

log ""
log "--- Puertos abiertos ---"

ss -tlnp | grep LISTEN

log ""
log "Reporte guardado en:"
log "$REPORTE"
