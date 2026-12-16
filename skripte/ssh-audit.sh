#!/bin/bash

set -Eeuo pipefail
umask 077

LOG="/var/log/company-admin/ssh-audit.log"
PERIOD="24 hours ago"

if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausfuehren."
    exit 1
fi

mkdir -p "$(dirname "$LOG")"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"
}

trap 'rc=$?; log "FEHLER in Zeile $LINENO"; exit "$rc"' ERR

echo "=== SSH-Sicherheitsaudit ==="
log "SSH-Audit gestartet."

STATUS=$(systemctl show ssh.service \
    --property=ActiveState --value)

log "SSH-Dienst: $STATUS"

EVENTS=$(journalctl -u ssh.service \
    --since "$PERIOD" --no-pager -o cat)

echo "=== Erfolgreiche Anmeldungen ===" | tee -a "$LOG"

printf '%s\n' "$EVENTS" | awk '
/Accepted / {print; count++}
END {print "Erfolgreiche Anmeldungen:", count+0}
' | tee -a "$LOG"

echo "=== Fehlgeschlagene Anmeldungen ==="

FAILED=$(printf '%s\n' "$EVENTS" | awk '
/Failed (password|publickey|keyboard-interactive)/ {count++}
END {print count+0}
')

log "Protokollierte Fehlversuche: $FAILED"

if (( FAILED > 0 )); then
    log "WARNUNG: Fehlversuche genauer untersuchen."
fi

echo "=== SSH-Konfiguration ==="

CONFIG=$(/usr/sbin/sshd -T)

ROOT_LOGIN=$(echo "$CONFIG" | awk '
$1 == "permitrootlogin" {print $2}
')

PASSWORD_LOGIN=$(echo "$CONFIG" | awk '
$1 == "passwordauthentication" {print $2}
')

log "PermitRootLogin: $ROOT_LOGIN"
log "PasswordAuthentication: $PASSWORD_LOGIN"

if [[ "$ROOT_LOGIN" == "no" ]]; then
    log "OK: Direkter Root-Login deaktiviert."
else
    log "HINWEIS: Root-Login nicht vollstaendig deaktiviert."
fi

log "SSH-Audit abgeschlossen."
