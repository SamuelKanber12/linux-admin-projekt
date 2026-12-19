# Technisches Fazit

Im Rahmen des Projekts wurde ein Ubuntu-Server für ein
simuliertes Unternehmen eingerichtet und administriert.

Die Lösung umfasst die Benutzer- und Rechteverwaltung,
SSH-Sicherheit, automatisierte Datensicherung, Wiederherstellung,
Systemüberwachung und regelmäßige Administrationsberichte.

Insgesamt wurden zehn Bash-Skripte entwickelt, 84 Testfälle
erfolgreich dokumentiert und zwölf Fehlerfälle untersucht.

## Grenzen und Weiterentwicklung

- Die Sicherungen liegen innerhalb der virtuellen Maschine.
  Für einen produktiven Einsatz ist eine externe Sicherung sinnvoll.
- Normale Cronjobs setzen einen laufenden Server voraus.
- Die gelegentlichen VM-Startprobleme bleiben ein Betriebsrisiko.
- Ausstehende Paket- und Sicherheitsupdates müssen im Rahmen
  einer geplanten Systemwartung berücksichtigt werden.

## Gesamtbewertung

Die geprüften administrativen Funktionen sind einsatzfähig.
Die Umsetzung, Tests und Fehleranalysen sind versioniert
und durch technische Nachweise belegt.
