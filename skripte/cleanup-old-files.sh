#!/bin/bash

# Automatische Bereinigung veralteter Backups und Berichte
# Autor: Samuel Kanber
# Arbeitspaket: AP9.1

# Bei Fehlern die Ausführung abbrechen
set -euo pipefail

# Nur berechtigte Benutzer dürfen das Skript ausführen
if [[ $EUID -ne 0 ]]; then
    echo "FEHLER: Bitte mit sudo ausführen."
    exit 1
fi

# Neue Protokolldateien vor fremdem Zugriff schützen
umask 077

# Festgelegte Verzeichnisse und Aufbewahrungszeiten
BACKUP_DIR="/backup/company"
LOG_DIR="/var/log/company-admin"
LOG_FILE="$LOG_DIR/cleanup-old-files.log"

BACKUP_DAYS=7
REPORT_DAYS=30

# Ausschließlich vorgesehene Verzeichnisse zulassen
for DIR in "$BACKUP_DIR" "$LOG_DIR"; do
    if [[ ! -d "$DIR" || "$(realpath -e "$DIR")" != "$DIR" ]]; then
        echo "FEHLER: Ungültiges Verzeichnis: $DIR"
        exit 1
    fi
done

# Testmodus oder reguläre Bereinigung auswählen
MODE="${1:-cleanup}"

case "$MODE" in
    cleanup|--dry-run) ;;
    *)
        echo "FEHLER: Unbekannter Parameter."
        exit 1
        ;;
esac

# Meldungen auf dem Bildschirm und im Protokoll ausgeben
log() {
    echo "$(date '+%F %T') | $*" | tee -a "$LOG_FILE"
}

# Funktion zur kontrollierten Dateibereinigung
cleanup() {
    local dir="$1"
    local pattern="$2"
    local days="$3"
    local before after

    before=$(find -P "$dir" -maxdepth 1 -type f \
        -name "$pattern" -printf '.' | wc -c)

    log "Dateimuster: $pattern"
    log "Dateien vorher: $before"

    # Im Testmodus nur betroffene Dateien anzeigen
    if [[ "$MODE" == "--dry-run" ]]; then
        find -P "$dir" -maxdepth 1 -type f \
            -name "$pattern" -mtime "+$((days - 1))" \
            -print | tee -a "$LOG_FILE"
    else
        # Nur passende alte Dateien löschen
        find -P "$dir" -maxdepth 1 -type f \
            -name "$pattern" -mtime "+$((days - 1))" \
            -delete -print | tee -a "$LOG_FILE"
    fi

    after=$(find -P "$dir" -maxdepth 1 -type f \
        -name "$pattern" -printf '.' | wc -c)

    log "Dateien nachher: $after"
    log "Gelöschte Dateien: $((before - after))"
}

# Bereinigung starten
log "Bereinigung gestartet - Modus: $MODE"

cleanup "$BACKUP_DIR" "company-20??-??-??_*.tar.gz" "$BACKUP_DAYS"
cleanup "$LOG_DIR" "log-report-20??-??-??_*.txt" "$REPORT_DAYS"
cleanup "$LOG_DIR" "daily-report-20??-??-??.txt" "$REPORT_DAYS"

log "Bereinigung erfolgreich abgeschlossen."
