#!/bin/bash

set -Eeuo pipefail

DATA="/opt/company/data"
LOG="/var/log/company-admin/setup-users.log"

# Administratorrechte pruefen
if [[ $EUID -ne 0 ]]; then
    echo "Fehler: Skript mit sudo ausfuehren."
    exit 1
fi

mkdir -p /var/log/company-admin

# Logging-Funktion
log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" | tee -a "$LOG"
}

# Fehlerbehandlung
trap 'log "FEHLER in Zeile $LINENO"; exit 1' ERR

log "Benutzerverwaltung gestartet"

# CSV-Dateien pruefen
for file in groups.csv users.csv; do
    if [[ ! -r "$DATA/$file" ]]; then
        log "FEHLER: $file fehlt oder ist nicht lesbar"
        exit 1
    fi
done

# Gruppen erstellen
while IFS=, read -r group description; do
    [[ -z "$group" ]] && continue

    if getent group "$group" >/dev/null; then
        log "Gruppe existiert bereits: $group"
    else
        groupadd "$group"
        log "Gruppe erstellt: $group"
    fi
done < <(tail -n +2 "$DATA/groups.csv")

# Benutzer erstellen
while IFS=, read -r username primary additional fullname; do
    [[ -z "$username" ]] && continue

    if id "$username" >/dev/null 2>&1; then
        log "Benutzer existiert bereits: $username"

        if [[ "$(id -gn "$username")" != "$primary" ]]; then
            log "FEHLER: Falsche Hauptgruppe bei $username"
            exit 1
        fi

        if [[ -n "$additional" ]]; then
            if ! id -Gn "$username" | tr ' ' '\n' | grep -Fxq "$additional"; then
                log "FEHLER: Zusatzgruppe fehlt bei $username"
                exit 1
            fi
        fi
    else
        if [[ -n "$additional" ]]; then
            useradd -m -s /bin/bash -g "$primary" \
                -G "$additional" -c "$fullname" "$username"
        else
            useradd -m -s /bin/bash -g "$primary" \
                -c "$fullname" "$username"
        fi

        log "Benutzer erstellt: $username"
    fi
done < <(tail -n +2 "$DATA/users.csv")

log "Benutzerverwaltung erfolgreich abgeschlossen"
