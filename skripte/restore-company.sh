#!/bin/bash

set -Eeuo pipefail
umask 077

LOG="/var/log/company-admin/restore-company.log"

if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausfuehren."
    exit 1
fi

mkdir -p "$(dirname "$LOG")"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"
}

trap 'rc=$?; log "FEHLER in Zeile $LINENO"; exit "$rc"' ERR

if [[ $# -ne 2 ]]; then
    echo "Verwendung: $0 ARCHIV DATEIPFAD"
    exit 1
fi

ARCHIVE="$1"
FILE="$2"

# Archiv pruefen
if [[ ! -f "$ARCHIVE" ]]; then
    log "FEHLER: Backup nicht gefunden."
    exit 1
fi

# Nur einzelne Dateien in Firmenordnern erlauben
if [[ ! "$FILE" =~ ^company/(it|sales|accounting|management|public)/[a-zA-Z0-9_.-]+$ ]]; then
    log "FEHLER: Ungueltiger Dateipfad."
    exit 1
fi

TARGET="/$FILE"

# Vorhandene Dateien nicht ueberschreiben
if [[ -e "$TARGET" || -L "$TARGET" ]]; then
    log "FEHLER: Zieldatei existiert bereits."
    exit 1
fi

# Zielverzeichnis und Archivinhalt pruefen
[[ "$(realpath -e "$(dirname "$TARGET")")" == "$(dirname "$TARGET")" ]]

gzip -t "$ARCHIVE"

ENTRY=$(tar -tvzf "$ARCHIVE" -- "$FILE")

if [[ "$ENTRY" != -* ]]; then
    log "FEHLER: Keine regulaere Datei."
    exit 1
fi

log "Wiederherstellung gestartet: $FILE"

tar --acls --xattrs --numeric-owner \
    --same-owner --same-permissions \
    --keep-old-files \
    -xzf "$ARCHIVE" -C / -- "$FILE"

test -f "$TARGET"

log "Wiederherstellung erfolgreich: $TARGET"

ls -l "$TARGET"
