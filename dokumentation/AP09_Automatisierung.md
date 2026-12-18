# AP9 – Automatisierung der Serveradministration

*Autor:* Samuel Kanber  
*Datum:* 18.12.2026  
*System:* Ubuntu Server

## 1. Zielsetzung

Wiederkehrende Administrationsaufgaben werden automatisiert,
um den manuellen Aufwand zu reduzieren und einen zuverlässigen
Serverbetrieb sicherzustellen.

## 2. Automatische Dateibereinigung

Das Skript cleanup-old-files.sh entfernt veraltete Dateien
ausschließlich aus den vorgesehenen Verzeichnissen.

| Dateityp | Aufbewahrungsdauer |
|---|---|
| Backups | 7 Tage |
| Datierte Log-Berichte | 30 Tage |
| Tagesberichte | 30 Tage |
| Aktive Protokolle | Keine Löschung |

Sicherheitsmaßnahmen:

- Überprüfung der Administratorrechte
- Festgelegte Verzeichnisse und Dateimuster
- Keine rekursive Bereinigung von Unterverzeichnissen
- Testmodus mit --dry-run
- Protokollierung der Dateianzahl vor und nach der Bereinigung

## 3. Administrator-Tagesbericht

Das Skript daily-admin-report.sh erstellt einen zentralen
Bericht mit folgenden Informationen:

- Speicherauslastung
- Dienste und Firewall
- SSH-Sicherheit
- Logauswertung
- Anzahl und Alter vorhandener Backups
- Zusammenfassung fehlgeschlagener Prüfungen

Bei einem Backupalter von mehr als 26 Stunden wird eine
Warnmeldung ausgegeben.

Der Bericht wird mit geschützten Dateiberechtigungen
gespeichert. Eine temporäre Datei verhindert, dass ein
unvollständiger Bericht als fertiger Bericht abgelegt wird.

## 4. Cron-Automatisierung

Die Aufgaben werden über die Crontab des root-Benutzers
ausgeführt. Die Serverzeitzone wurde auf Europe/Berlin
eingestellt.

| Aufgabe | Cron-Ausdruck |
|---|---|
| Backup | 0 17 * * * |
| Tagesbericht | 30 16 * * * |
| Speicherprüfung | 0 * * * * |
| Log-Bericht | 0 18 * * 5 |
| Dateibereinigung | 0 19 * * 5 |

Die Konfiguration wurde exportiert und versioniert.

## 5. Funktionstests

| Test | Ergebnis |
|---|---|
| Veraltete Dateien im Testmodus erkennen | Bestanden |
| Drei veraltete Testdateien löschen | Bestanden |
| Aktuelle Backups erhalten | Bestanden |
| Tagesbericht erzeugen | Bestanden |
| Veraltetes Backup erkennen | Bestanden |
| Cron-Backup automatisch ausführen | Bestanden |
| Aktuelles Backup erkennen | Bestanden |

Für den Cron-Funktionstest wurde ein temporärer Auftrag
eingerichtet. Am 18.12.2026 um 10:40:01 Uhr wurde das
Backup erfolgreich automatisch erstellt. Anschließend
wurde der temporäre Testauftrag wieder entfernt.

Der automatische Start aller fünf regulären Zeitpläne
zu ihren jeweiligen Sollzeiten wurde noch nicht einzeln
nachgewiesen.

## 6. Skripte und Konfiguration

- [Bereinigungsskript](../skripte/cleanup-old-files.sh)
- [Tagesbericht-Skript](../skripte/daily-admin-report.sh)
- [Cron-Konfiguration](../konfiguration/AP09-root-crontab.txt)

## 7. Testnachweise und Screenshots

- [Testmodus](../screenshots/AP09_01_Cleanup.png)
- [Erfolgreiche Bereinigung](../screenshots/AP09_02_Cleanup_erfolg.png)
- [Tagesbericht mit Warnmeldung](../screenshots/AP09_03_Tagesbericht.png)
- [Cron-Zeitplan](../screenshots/AP09_04_Cron_Zeitplan.png)
- [Automatisches Backup](../screenshots/AP09_05_Cron_Backup.png)
- [Aktueller Backup-Status](../screenshots/AP09_06_Backup_status.png)

### Protokolldateien

- [Bereinigungsprotokoll](../nachweise/AP09/cleanup-old-files.log)
- [Cron-Testprotokoll](../nachweise/AP09/cron-test.log)
- [Tagesbericht-Zusammenfassung](../nachweise/AP09/daily-report-summary.txt)

## 8. Fazit

Die implementierten Skripte reduzieren wiederkehrenden
Administrationsaufwand. Die Funktion der Dateibereinigung,
der Berichtserstellung und eines automatischen Cron-Backups
wurde praktisch nachgewiesen.

## 9. Sicherheitsbewertung

Die UFW-Firewall ist aktiv und blockiert eingehende
Verbindungen standardmäßig. SSH über TCP-Port 22
ist ausdrücklich freigegeben.

Die SSH-Schlüsselauthentifizierung ist aktiv.
Passwortanmeldungen bleiben vorübergehend für
kontrollierte Fehlersimulationen erlaubt.

PermitRootLogin without-password verhindert die
Root-Anmeldung mit Passwort, jedoch nicht vollständig
die Anmeldung mit einem Schlüssel.

Die sudo-Gruppe enthält samuel und admin.
Administrative Rechte werden nur vorgesehenen
Administratorkonten zugewiesen.

Eine weitere SSH-Härtung erfolgt nach den Fehlertests.

[Nachweis: Sicherheitsstatus](../screenshots/AP09_07_Sicherheitsstatus.png)

*Aktualisierung:* Die angekündigte SSH-Härtung wurde in [AP10](AP10_Betriebsstoerungen.md) umgesetzt und erfolgreich getestet.
