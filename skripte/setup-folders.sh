#!/bin/bash

set -euo pipefail

# Root-Berechtigungen pruefen
if [[ $EUID -ne 0 ]]; then
    echo "Bitte mit sudo ausfuehren."
    exit 1
fi

# Voraussetzungen pruefen
command -v setfacl >/dev/null
command -v getfacl >/dev/null

for group in it sales accounting management employees; do
    getent group "$group" >/dev/null
done

# Hauptverzeichnis erstellen
mkdir -p /company
chown root:root /company
chmod 755 /company

# Abteilungsordner erstellen
for department in it sales accounting management; do
    folder="/company/$department"

    mkdir -p "$folder"
    chown root:"$department" "$folder"
    chmod 2770 "$folder"

    # IT-Verwaltungsrechte
    setfacl -m g:it:rwx "$folder"

    # Vererbung der Zugriffsrechte
    setfacl -d -m u::rwx,g::rwx,g:it:rwx,m::rwx,o::--- "$folder"

    echo "Konfiguriert: $folder"
done

# Gemeinsamer Mitarbeiterordner
mkdir -p /company/public
chown root:employees /company/public
chmod 2770 /company/public
setfacl -m g:it:rwx /company/public
setfacl -d -m u::rwx,g::rwx,g:it:rwx,m::rwx,o::--- /company/public

# Backup-Verzeichnis absichern
mkdir -p /backup/company
chown root:root /backup /backup/company
chmod 700 /backup /backup/company

# Abschlussuebersicht
echo "Firmenordner erfolgreich konfiguriert."
ls -ld /company/*
ls -ld /backup/company

echo "ACL-Berechtigungen:"
getfacl -p /company/*

