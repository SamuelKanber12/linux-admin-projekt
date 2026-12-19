# Bash-Skripte

Alle Serverskripte liegen unter /opt/company/scripts/.
Die versionierten Projektkopien befinden sich im Git-Ordner skripte/.

| Skript | Aufgabe | Funktionsnachweis |
|---|---|---|
| setup-users.sh | Benutzer- und Gruppenverwaltung | AP4 |
| setup-folders.sh | Ordnerstruktur und ACLs | AP5 und AP11 |
| backup-company.sh | Datensicherung und Aufbewahrung | AP7 und AP9 |
| restore-company.sh | Wiederherstellung aus Sicherungen | AP7 |
| check-disk.sh | Speicherüberwachung | AP8 und AP10 |
| check-services.sh | Überwachung der Systemdienste | AP8 und AP10 |
| ssh-audit.sh | Auswertung von SSH-Anmeldungen | AP8 und AP10 |
| log-report.sh | Zusammenfassung der Systemprotokolle | AP8 und AP11 |
| cleanup-old-files.sh | Bereinigung veralteter Dateien | AP9 und AP11 |
| daily-admin-report.sh | Zusammengefasster Administratorbericht | AP9 und AP11 |

Die Syntax aller zehn Skripte wurde mit bash -n geprüft.
Der SHA256-Vergleich bestätigt identische Skriptinhalte auf Server
und im lokalen Git-Projekt.

[Alle Skripte](../skripte/)

[Testprotokoll](09_testprotokoll.md)
