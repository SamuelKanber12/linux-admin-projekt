# AP11 – Qualitätssicherung

## Ziel

Abschließende Überprüfung der technischen Umsetzung,
Berechtigungen, Automatisierung und Projektdokumentation.

## Ergebnisse vom 19.12.2026

- Alle zehn Bash-Skripte bestehen die Syntaxprüfung.
- Die SHA256-Prüfsummen aller zehn Serverskripte stimmen
  mit den lokalen Projektdateien überein.
- Die ACL-Vererbung wurde praktisch bestätigt.
- Das Ordnerskript wurde zweimal erfolgreich ausgeführt.
  Die geprüften Berechtigungen blieben unverändert.
- SSH, Cron und UFW sind aktiv.
- Die tatsächliche Speicherbelegung beträgt 40 Prozent.
- Das manuelle Abschlussbackup wurde erfolgreich erstellt.
- Alle fünf geplanten Cron-Aufrufe wurden nachgewiesen.
- Die Dateibereinigung wurde zusätzlich im Testmodus geprüft.
- Der temporäre Cron-Testauftrag wurde anschließend entfernt.

## Beobachtete Einschränkung

Die VM wurde erst um 16:41 Uhr gestartet. Der reguläre
Tagesbericht um 16:30 Uhr wurde deshalb nicht ausgeführt.
Die verpasste Sicherungs- und Berichtserstellung wurde
manuell nachgeholt.

Reguläre Cronjobs benötigen einen laufenden Server.
Persistente systemd-Timer wären eine mögliche Erweiterung.

## Testprotokoll

Die offenen Testfälle T28 und T29 wurden abgeschlossen.
Insgesamt sind 84 Testfälle dokumentiert.

[Zum Testprotokoll](09_testprotokoll.md)

## Technische Nachweise

- [Syntaxprüfung](../nachweise/AP11/syntax-pruefung.txt)
- [Skriptvergleich](../nachweise/AP11/skriptvergleich.txt)
- [Cron-Ausführungen](../nachweise/AP11/cron-ausfuehrungen.log)
- [Cron-Testplan](../nachweise/AP11/cron-testplan.txt)

## Screenshot-Nachweise

- [AP11_01_Syntaxprüfung](../screenshots/AP11_01_Syntaxprüfung.png)
- [AP11_02_ACL_Vererbung](../screenshots/AP11_02_ACL_Vererbung.png)
- [AP11_03_Idempotenz](../screenshots/AP11_03_Idempotenz.png)
- [AP11_04_Systemstatus](../screenshots/AP11_04_Systemstatus.png)
- [AP11_05_Backup_Tagesbericht](../screenshots/AP11_05_Backup_Tagesbericht.png)
- [AP11_06_Cron_Abschluss](../screenshots/AP11_06_Cron_Abschluss.png)
- [AP11_07_Skriptvergleich](../screenshots/AP11_07_Skriptvergleich.png)

- [AP11_08_PAM_Nachtest](../screenshots/AP11_08_PAM_Nachtest.png)

## Abschließende PAM-Korrektur

Der veraltete optionale PAM-Eintrag wurde nach einer Sicherung
der Originalkonfiguration auskommentiert. Die erneute lokale
Anmeldung war erfolgreich; der Modulfehler trat nicht erneut auf.

[Technisches Fazit](11_fazit.md)
