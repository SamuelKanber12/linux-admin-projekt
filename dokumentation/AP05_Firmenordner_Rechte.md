# AP 5 - Firmenordner und Zugriffsrechte

## 1. Zielsetzung

Die Unternehmensdaten werden nach Abteilungen
getrennt und vor unberechtigten Zugriffen
geschuetzt.

## 2. Rechtekonzept

| Ordner | Besitzer | Gruppe | Rechte |
|---|---|---|---|
| /company/it | root | it | 2770 |
| /company/sales | root | sales | 2770 |
| /company/accounting | root | accounting | 2770 |
| /company/management | root | management | 2770 |
| /company/public | root | employees | 2770 |
| /backup/company | root | root | 700 |

## 3. Begründung

Jede Abteilung erhaelt einen eigenen Ordner.
Andere Abteilungen erhalten keinen Zugriff.

Der gemeinsame Ordner public steht allen
Mitgliedern der Gruppe employees zur Verfuegung.

Die IT-Abteilung erhaelt zusaetzliche
Verwaltungsrechte mittels POSIX ACL.

Der Backup-Ordner wird besonders geschuetzt,
da Backups sensible Unternehmensdaten enthalten.

## 4. Sicherheitsprinzip

Es gilt das Least-Privilege-Prinzip.
Benutzer erhalten nur diejenigen Berechtigungen,
die sie fuer ihre Aufgaben benoetigen.


## 5. Technische Umsetzung

Das Paket acl wurde auf server01 installiert.
Die Programme setfacl und getfacl stehen bereit.

Das Skript setup-folders.sh wurde lokal entwickelt,
auf Syntaxfehler geprueft und per SCP uebertragen.

Speicherort auf dem Server:
/opt/company/scripts/setup-folders.sh

## 6. SetGID und ACL

Die Firmenordner erhalten die Rechte 2770.
Durch SetGID erben neue Dateien und Unterordner
die jeweilige Abteilungsgruppe.

Mittels POSIX ACL erhaelt die IT-Gruppe
zusaetzliche Verwaltungsrechte.

Default ACLs regeln die Vererbung der
Zugriffsrechte auf neu erstellte Inhalte.

## 7. Funktionstests

| Benutzer | Zielordner | Soll | Ist |
|---|---|---|---|
| sales01 | sales | Erlaubt | Erlaubt |
| sales01 | accounting | Verweigert | Verweigert |
| it.admin | accounting | Erlaubt | Erlaubt |
| intern01 | public | Erlaubt | Erlaubt |

Alle vier Zugriffstests waren erfolgreich.

## 8. Weitere Qualitaetssicherung

Die Rechtevererbung und die wiederholte
Skriptausfuehrung werden separat ueberprueft.

## 9. Sicherheit

Der Backup-Ordner ist mit 700 geschuetzt.
Unberechtigte Abteilungen haben keinen
Zugriff auf die jeweiligen Firmenordner.


## 10. Screenshot-Nachweise

- [AP05_01_ACL_Installation.png](../screenshots/AP05_01_ACL_Installation.png)
- [AP05_02_Syntaxpruefung.png](../screenshots/AP05_02_Syntaxpruefung.png)
- [AP05_03_Dateiuebertragung.png](../screenshots/AP05_03_Dateiuebertragung.png)
- [AP05_04_Ordnerstruktur.png](../screenshots/AP05_04_Ordnerstruktur.png)
- [AP05_05_ACL_Berechtigungen.png](../screenshots/AP05_05_ACL_Berechtigungen.png)
- [AP05_06_Zugriffstests.png](../screenshots/AP05_06_Zugriffstests.png)
- [AP05_07_Rechtevererbung.png](../screenshots/AP05_07_Rechtevererbung.png)
- [AP05_08_Idempotenztest.png](../screenshots/AP05_08_Idempotenztest.png)

## Abschlusskontrolle am 19.12.2026

Die Testfälle T28 und T29 wurden erfolgreich abgeschlossen.
ACL-Vererbung und Idempotenz des Ordnerskripts sind nachgewiesen.

[Abschlussprüfung AP11](AP11_Qualitaetssicherung.md)
