# AP10 – Betriebsstörungen und Fehleranalyse

*Autor:* Samuel Kanber  
*Datum:* 18.12.2026

## Admin-Fall 4 – Fehlendes Backup

*Ausgangslage:* Der Tagesbericht meldete ein veraltetes Backup.
Das letzte vorhandene Backup stammte vom 16.12.2026.

*Analyse:* Cron-Dienst, Zeitplan, Skriptpfad,
Ausführungsberechtigungen und Backup-Protokoll wurden geprüft.

*Korrektur:* Die automatische Sicherung wurde in AP9
eingerichtet.

*Nachtest:* Am 18.12.2026 um 10:40:01 Uhr wurde
ein neues Backup automatisch durch Cron erzeugt.
Der Tagesbericht meldete anschließend ein aktuelles Backup.

## Admin-Fall 5 – SSH-Verbindungsfehler

*Ausgangslage:* SSH-Dienst und SSH-Socket wurden
kontrolliert über die VirtualBox-Konsole gestoppt.

*Analyse:* Eine neue SSH-Verbindung schlug fehl.
Das Überwachungsskript meldete den inaktiven SSH-Dienst.

*Korrektur:* SSH-Socket und SSH-Dienst wurden über
die direkte VM-Konsole erneut gestartet.

*Nachtest:* Beide Einheiten waren aktiv und
die SSH-Verbindung konnte wieder aufgebaut werden.

## Admin-Fall 6 – Fehlerhafter Cron-Aufruf

*Ausgangslage:* Das Speicherprüfungs-Skript funktionierte
manuell, aber nicht mit einem relativen Pfad im Cron-Test.

*Ursache:* Der relative Pfad bezog sich auf das
Arbeitsverzeichnis /root statt auf /opt/company/scripts.

*Korrektur:* Verwendung des absoluten Skriptpfades.

*Nachtest:* Die automatische Speicherprüfung wurde
um 12:05:01 Uhr erfolgreich durch Cron ausgeführt.
Die temporären Testaufträge wurden entfernt.

## Admin-Fall 7 – Gelöschte Datei

Die Wiederherstellung wurde bereits in AP7 praktisch
durchgeführt. Die Integrität der wiederhergestellten
Datei wurde anhand ihrer Prüfsumme überprüft.

## Admin-Fall 8 – Administrator-Tagesbericht

Der Tagesbericht wurde bereits in AP9 erstellt.
Sowohl ein veraltetes als auch ein aktuelles Backup
wurden korrekt erkannt und verständlich bewertet.

## Admin-Fall 9 – Fehlgeschlagene SSH-Anmeldung

*Ausgangslage:* Mit dem nicht existierenden Testbenutzer
ap10-test wurde bewusst ein falscher Login erzeugt.

*Analyse:* Das Systemprotokoll zeigte einen ungültigen
Benutzer und eine fehlgeschlagene Passwortanmeldung.
Das SSH-Audit erkannte genau einen Fehlversuch.

*Bewertung:* Einzelne Fehlversuche sind nicht automatisch
ein Angriff. Wiederholte oder unbekannte Anmeldeversuche
müssen jedoch genauer untersucht werden.

### Zusätzliche SSH-Härtung

Die SSH-Konfiguration wurde anschließend verbessert:

- Direkte Root-Anmeldungen deaktiviert
- Passwortauthentifizierung deaktiviert
- Interaktive Passwortauthentifizierung deaktiviert
- Schlüsselauthentifizierung beibehalten

Die Konfiguration wurde vor dem Neuladen geprüft.
Ein neuer Schlüssel-Login war erfolgreich.
Ein Login ohne SSH-Schlüssel wurde verweigert.

## Admin-Fall 10 – Unsichere Backup-Berechtigungen

*Ausgangslage:* Ein Testbackup wurde mit den
Berechtigungen 755 für das Verzeichnis und 644
für die Datei bereitgestellt.

*Risiko:* Normale Mitarbeiter konnten vertrauliche
Daten aus dem Testbackup lesen.

*Korrektur:* Verzeichnisberechtigung auf 700 und
Dateiberechtigung auf 600 geändert.

*Nachtest:* Der Zugriff durch sales01 wurde verweigert.
Auch der echte Backup-Ordner war für sales01 unzugänglich.

Die produktiven Backups wurden während der Simulation
nicht verändert.

## Zusätzlicher Test – Simulierter voller Speicher

Die Speicherprüfung wurde mit künstlichen df-Werten
in einer temporären Skriptkopie getestet.

| Auslastung | Erwartung | Ergebnis |
|---|---|---|
| 79 Prozent | OK | Bestanden |
| 80 Prozent | Warnung | Bestanden |
| 100 Prozent | Warnung | Bestanden |

Der tatsächliche Speicher war weiterhin zu 40 Prozent
belegt. Die produktive Festplatte wurde nicht gefüllt.
Die Simulation wurde separat protokolliert.

## Konfiguration und Testnachweise

- [SSH-Härtung](../konfiguration/00-company-hardening.conf)
- [SSH-Sicherheitsstatus](../nachweise/AP10/ssh-security-status.txt)
- [Fehlerhafter Cron-Aufruf](../nachweise/AP10/cron-path-error.log)
- [Erfolgreicher Cron-Aufruf](../nachweise/AP10/cron-path-ok.log)
- [Speichersimulation](../nachweise/AP10/disk-ap10-test.log)
- [SSH-Fehlversuch](../nachweise/AP10/ssh-fehlversuch.log)
- [Dienstprüfung](../nachweise/AP10/service-test.log)

## Screenshots

- [AP10_01_Backup_Fehleranalyse](../screenshots/AP10_01_Backup_Fehleranalyse.png)
- [AP10_02_SSH_Gestoppt](../screenshots/AP10_02_SSH_Gestoppt.png)
- [AP10_03_SSH_Verbindungsfehler](../screenshots/AP10_03_SSH_Verbindungsfehler.png)
- [AP10_04_Dienstfehler](../screenshots/AP10_04_Dienstfehler.png)
- [AP10_05_SSH_Wiederhergestellt](../screenshots/AP10_05_SSH_Wiederhergestellt.png)
- [AP10_06_Cron_Pfadfehler](../screenshots/AP10_06_Cron_Pfadfehler.png)
- [AP10_07_SSH_Felversuch](../screenshots/AP10_07_SSH_Felversuch.png)
- [AP10_08_SSH_Härtung](../screenshots/AP10_08_SSH_Härtung.png)
- [AP10_09_Backup_Berechtigngen](../screenshots/AP10_09_Backup_Berechtigngen.png)
- [AP10_Sepicher_Simulation](../screenshots/AP10_Sepicher_Simulation.png)
