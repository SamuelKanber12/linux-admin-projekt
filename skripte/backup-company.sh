#!/bin/bash

set -Eeuo pipefail
umask 077

SOURCE="/company"
DEST="/backup/company"
LOG="/var/log/company-admin/backup-company.log"

# Root-Berechtigungen pruefen
if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausfuehren."
    exit 1
fi

mkdir -p "$(dirname "$LOG")"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"
}

trap 'rc=$?; log "FEHLER in Zeile $LINENO"; exit "$rc"' ERR

# Verzeichnisse pruefen
if [[ ! -d "$SOURCE" || ! -d "$DEST" ]]; then
    log "FEHLER: Quell- oder Zielordner fehlt."
    exit 1
fi

STAMP=$(date '+%Y-%m-%d_%H-%M-%S_%N')
ARCHIVE="$DEST/company-$STAMP.tar.gz"

TEMP=$(mktemp "$DEST/.backup-XXXXXX")
trap 'rm -f -- "$TEMP"' EXIT

log "Backup gestartet."

# Daten inklusive ACLs sichern
tar --acls --xattrs --numeric-owner \
    -czf "$TEMP" -C / company

# Archiv auf Integritaet pruefen
gzip -t "$TEMP"
tar -tzf "$TEMP" > /dev/null

mv -- "$TEMP" "$ARCHIVE"

log "Backup erfolgreich: $ARCHIVE"
log "Groesse: $(du -h "$ARCHIVE" | cut -f1)"

# Alte Backups entfernen
find "$DEST" -maxdepth 1 -type f \
    -name 'company-*.tar.gz' \
    ! -newermt '7 days ago' \
    -print -delete >> "$LOG"

log "Backup abgeschlossen."
