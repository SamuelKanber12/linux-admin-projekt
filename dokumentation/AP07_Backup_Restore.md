# AP 7 - Backup und Restore

## 1. Zielsetzung

Unternehmensdaten werden regelmaessig gesichert
und bei Datenverlust wiederhergestellt.

## 2. Backup-Konzept

- Quelle: /company
- Ziel: /backup/company
- Archivformat: tar.gz
- Dateiname mit Datum und Uhrzeit
- Aufbewahrungsdauer: 7 Tage
- Archivberechtigungen: 600
- Sicherung von Besitzern, Gruppen und ACLs
- Integritaetspruefung mit gzip und tar

## 3. Skripte

- /opt/company/scripts/backup-company.sh
- /opt/company/scripts/restore-company.sh

## 4. Protokollierung

- /var/log/company-admin/backup-company.log
- /var/log/company-admin/restore-company.log

## 5. Praktischer Restore-Test

Eine Testdatei wurde im Vertriebsordner erstellt.
Vor dem Backup wurde ihre SHA-256-Pruefsumme
gespeichert.

Nach erfolgreicher Sicherung wurde die Datei
geloescht und aus dem Archiv wiederhergestellt.

Ergebnisse:
- Datei wiederhergestellt
- SHA-256-Pruefsumme identisch
- Besitzer: sales01
- Gruppe: sales
- Berechtigungen: 660
- IT-ACL vorhanden

## 6. Fehleranalyse

Der erste Restore scheiterte aufgrund der
inkompatiblen tar-Optionen --keep-old-files
und --no-overwrite-dir.

Die Option --no-overwrite-dir wurde entfernt.
Der anschliessende Restore war erfolgreich.

## 7. Automatische Bereinigung

Eine Backup-Kopie wurde auf ein Alter von
acht Tagen gesetzt.

Beim erneuten Backup wurde diese automatisch
entfernt. Die aktuelle Sicherung blieb erhalten.

Der Bereinigungstest war erfolgreich.

## 8. Sicherheitsbewertung

Backups sind ausschliesslich fuer root zugaenglich.
Das Restore-Skript verhindert das Ueberschreiben
bereits vorhandener Dateien.

Die Backups befinden sich momentan auf derselben
virtuellen Maschine. Fuer einen produktiven Einsatz
waere eine externe Datensicherung erforderlich.

## 9. Fazit

Backup, Wiederherstellung und automatische
Bereinigung wurden praktisch erfolgreich getestet.

## Screenshot-Nachweise

- [AP07_01_Backup.Erfolg.png](../screenshots/AP07_01_Backup.Erfolg.png)
- [AP07_02_Restore.fehler.png](../screenshots/AP07_02_Restore.fehler.png)
- [AP07_03_restore.erfolg.png](../screenshots/AP07_03_restore.erfolg.png)
- [AP07_04_Backup.vereinigung.png](../screenshots/AP07_04_Backup.vereinigung.png)
