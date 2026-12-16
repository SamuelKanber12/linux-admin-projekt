#!/bin/bash

set -Eeuo pipefail
umask 077

LOG_DIR="/var/log/company-admin"
LOG="$LOG_DIR/log-report.log"
REPORT="$LOG_DIR/log-report-$(date '+%Y-%m-%d_%H-%M-%S').txt"
PERIOD="24 hours ago"

if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausfuehren."
    exit 1
fi

mkdir -p "$LOG_DIR"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"
}

trap 'rc=$?; log "FEHLER in Zeile $LINENO"; exit "$rc"' ERR

log "Logauswertung gestartet."

EVENTS=$(journalctl -u ssh.service \
    --since "$PERIOD" --no-pager -o cat)

{
    echo "======================================"
    echo "XYZ GmbH - System- und Logbericht"
    echo "======================================"
    echo "Server: $(hostname)"
    echo "Datum: $(date)"
    echo "Zeitraum: letzte 24 Stunden"

    echo
    echo "=== Systemzustand ==="
    uptime

    echo
    echo "=== Systemwarnungen und Fehler ==="
    journalctl -p warning --since "$PERIOD" \
        --no-pager -n 30

    echo
    echo "=== SSH-Meldungen ==="
    printf '%s\n' "$EVENTS" | tail -n 15

    echo
    echo "=== SSH-Anmeldestatistik ==="
    printf '%s\n' "$EVENTS" | awk '
    /Accepted / {success++}
    /Failed (password|publickey|keyboard-interactive)/ {failed++}
    END {
        print "Erfolgreiche Anmeldungen:", success+0
        print "Fehlgeschlagene Anmeldungen:", failed+0
    }'

    echo
    echo "=== Angemeldete Benutzer ==="
    who

    echo
    echo "=== Wichtige Dienste ==="

    for service in ssh cron ufw; do
        status=$(systemctl show "$service.service" \
            --property=ActiveState --value)
        echo "$service: $status"
    done

    echo
    echo "=== Fehlgeschlagene Dienste ==="
    systemctl --failed --no-pager

    echo
    echo "=== Ende des Berichts ==="

} > "$REPORT"

cat "$REPORT"

log "Bericht erfolgreich erstellt: $REPORT"
