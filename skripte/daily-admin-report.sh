#!/bin/bash

# Automatischer Administrator-Tagesbericht
# Autor: Samuel Kanber
# Arbeitspaket: AP9.2

set -euo pipefail

# Ausführung nur mit Administratorrechten erlauben
if [[ $EUID -ne 0 ]]; then
    echo "FEHLER: Bitte mit sudo ausführen."
    exit 1
fi

# Berichte vor unberechtigtem Zugriff schützen
umask 077

# Verzeichnisse und Dateinamen festlegen
SCRIPT_DIR="/opt/company/scripts"
LOG_DIR="/var/log/company-admin"
BACKUP_DIR="/backup/company"
REPORT="$LOG_DIR/daily-report-$(date +%F).txt"

# Temporäre Datei verwenden, um unvollständige Berichte zu vermeiden
TEMP_REPORT=$(mktemp "$LOG_DIR/.daily-report-XXXXXX")
trap 'rm -f -- "$TEMP_REPORT"' EXIT

ERRORS=0

# Funktion zur Ausführung vorhandener Prüfs skripte
run_check() {
    local title="$1"
    local script="$2"

    printf '\n===== %s =====\n' "$title"

    if "$SCRIPT_DIR/$script"; then
        echo "Prüfskript erfolgreich ausgeführt."
    else
        echo "FEHLER: Prüfskript konnte nicht erfolgreich ausgeführt werden."
        ERRORS=$((ERRORS + 1))
    fi
}

# Alle Ergebnisse in den Tagesbericht schreiben
{
    echo "========================================"
    echo "      ADMINISTRATOR-TAGESBERICHT"
    echo "========================================"
    echo "Datum: $(date '+%d.%m.%Y %H:%M:%S')"
    echo "Server: $(hostname)"

    # Aktuelle Systemprüfungen durchführen
    run_check "SPEICHERAUSLASTUNG" "check-disk.sh"
    run_check "DIENSTE UND FIREWALL" "check-services.sh"
    run_check "SSH-SICHERHEIT" "ssh-audit.sh"
    run_check "LOGAUSWERTUNG" "log-report.sh"

    # Vorhandene Backups überprüfen
    printf '\n===== BACKUP-STATUS =====\n'

    if [[ -d "$BACKUP_DIR" ]]; then
        COUNT=$(find "$BACKUP_DIR" -maxdepth 1 -type f \
            -name "company-20??-??-??_*.tar.gz" \
            -printf '.' | wc -c)

        echo "Vorhandene Backups: $COUNT"

        LATEST=$(find "$BACKUP_DIR" -maxdepth 1 -type f \
            -name "company-20??-??-??_*.tar.gz" \
            -printf '%T@ %p\n' | sort -nr | sed -n '1p')

        if [[ -n "$LATEST" ]]; then
            FILE="${LATEST#* }"
            echo "Neuestes Backup: $FILE"
            echo "Erstellt: $(stat -c '%y' "$FILE")"

            # Alter des neuesten Backups überprüfen
            AGE=$(( $(date +%s) - $(stat -c '%Y' "$FILE") ))

            if (( AGE > 26 * 3600 )); then
                echo "WARNUNG: Neuestes Backup ist älter als 26 Stunden."
            else
                echo "OK: Backup ist aktuell."
            fi
        else
            echo "WARNUNG: Kein Backup vorhanden!"
        fi
    else
        echo "FEHLER: Backup-Verzeichnis fehlt."
        ERRORS=$((ERRORS + 1))
    fi

    # Abschließende Zusammenfassung
    printf '\n===== ZUSAMMENFASSUNG =====\n'
    echo "Fehlgeschlagene Prüfskripte/Verzeichnisprüfungen: $ERRORS"
    echo "Bericht erstellt: $(date '+%F %T')"

} > "$TEMP_REPORT" 2>&1

# Fertigen Bericht speichern
mv -fT -- "$TEMP_REPORT" "$REPORT"

echo "Tagesbericht gespeichert: $REPORT"

# Fehlerstatus für die automatische Ausführung zurückgeben
if (( ERRORS > 0 )); then
    exit 1
fi
