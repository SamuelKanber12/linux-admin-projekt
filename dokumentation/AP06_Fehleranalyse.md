# AP 6 - Benutzer- und Rechtefehler

## Admin-Fall 1 - Fehlende Schreibberechtigung

- Ausgangslage: sales01 kann nicht im Vertrieb schreiben.
- Simulation: Schreibrecht der Abteilungsgruppe entfernt.
- Analyse: id, ls -ld und getfacl.
- Ursache: Gruppenberechtigung r-x statt rwx.
- Loesung: Urspruengliche ACL wiederhergestellt.
- Nachtest: Schreibzugriff erfolgreich.
- Status: Behoben.

## Admin-Fall 2 - Unzulaessiger Zugriff

- Ausgangslage: Vertrieb kann Buchhaltungsordner lesen.
- Simulation: Zusaetzliche ACL fuer die Gruppe sales.
- Analyse: getfacl und Zugriffstest mit sales01.
- Ursache: Unzulaessiger ACL-Eintrag group:sales:r-x.
- Loesung: Urspruengliche ACL wiederhergestellt.
- Nachtest: Permission denied.
- Status: Behoben.

## Admin-Fall 3 - Neuer Mitarbeiter

- Ausgangslage: Neuer Mitarbeiter im Vertrieb.
- Massnahme: users.csv um sales03 erweitert.
- Umsetzung: setup-users.sh erneut ausgefuehrt.
- Primaergruppe: sales.
- Zusatzgruppe: employees.
- Home-Verzeichnis: /home/sales03.
- Berechtigungen: 750.
- Nachtest: Schreibzugriff im Vertrieb erfolgreich.
- Logging: Benutzererstellung protokolliert.
- Status: Erfolgreich abgeschlossen.

## Fazit

Fehlerhafte Berechtigungen koennen gezielt
analysiert und korrigiert werden.

Die CSV-basierte Benutzerverwaltung ermoeglicht
die automatisierte Integration neuer Mitarbeiter.

## Screenshot-Nachweise

- [AP06_01_Schreibberechtigung.png](../screenshots/AP06_01_Schreibberechtigung.png)
- [AP06_02_zugriff.png](../screenshots/AP06_02_zugriff.png)
- [AP06_03_Mitabeiterneu.png](../screenshots/AP06_03_Mitabeiterneu.png)
