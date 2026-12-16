#!/bin/bash

set -Eeuo pipefail

LOG="/var/log/company-admin/disk.log"
THRESHOLD=80

if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausfuehren."
    exit 1
fi

mkdir -p "$(dirname "$LOG")"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"
}

trap 'rc=$?; log "FEHLER in Zeile $LINENO"; exit "$rc"' ERR

echo "=== Speicherpruefung ==="
echo "Server: $(hostname)"

log "Speicherpruefung gestartet."

DATA=$(df -hP / /company /backup/company)

echo "$DATA" | tee -a "$LOG"

while read -r device size used free percent mount; do

    usage=${percent%\%}

    if (( usage >= THRESHOLD )); then
        log "WARNUNG: $mount zu ${usage}% belegt!"
    else
        log "OK: $mount zu ${usage}% belegt."
    fi

done < <(echo "$DATA" | tail -n +2 | sort -u)

log "Speicherpruefung abgeschlossen."
