#!/bin/bash

set -Eeuo pipefail

LOG="/var/log/company-admin/services.log"

if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausfuehren."
    exit 1
fi

mkdir -p "$(dirname "$LOG")"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"
}

trap 'rc=$?; log "FEHLER in Zeile $LINENO"; exit "$rc"' ERR

echo "=== Diensteueberwachung ==="

log "Dienstepruefung gestartet."

for service in ssh cron ufw; do

    status=$(systemctl show "$service.service" \
        --property=ActiveState --value)

    if [[ "$status" == "active" ]]; then
        log "OK: $service ist aktiv."
    else
        log "WARNUNG: $service ist $status."
    fi

done

echo "=== Firewall-Status ==="

LC_ALL=C ufw status verbose | tee -a "$LOG"

log "Dienstepruefung abgeschlossen."
