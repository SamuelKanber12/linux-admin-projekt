# Fehlerprotokoll - XYZ GmbH

## F01 - Startprobleme der virtuellen Maschine

- Arbeitspaket: AP 2 und AP 4
- Fehler: Ubuntu bleibt beim Start haengen.
- Analyse: Kernelprotokolle und Recovery-Modus.
- Auffaelligkeit: Fehler der virtuellen Grafiktreiber.
- Massnahme: Grafikcontroller gewechselt.
- Ergebnis: Keine Verbesserung durch Wechsel allein.
- Loesung: Kernelparameter nomodeset in GRUB.
- Funktionstest: Neustart und SSH erfolgreich.
- Status: Erfolgreich umgangen.
- Genaue Fehlerursache nicht abschliessend bestaetigt.

## F02 - SSH-Verbindung fehlgeschlagen

- Arbeitspaket: AP 3
- Fehler: Connection refused.
- Ursache: Windows-SSH-Befehl auf dem Server ausgefuehrt.
- Loesung: Befehl in Windows PowerShell ausgefuehrt.
- Funktionstest: SSH-Anmeldung erfolgreich.
- Status: Behoben.

## F03 - Fehlerhafte GRUB-Konfiguration

- Arbeitspaket: AP 4
- Fehler: Bootparameter falsch eingetragen.
- Ursache: Falsche Gross- und Kleinschreibung
  sowie doppelte Variablendefinition.
- Loesung: GRUB-Konfiguration korrigiert.
- Massnahme: update-grub ausgefuehrt.
- Funktionstest: Neustart erfolgreich.
- Status: Behoben.

## F04 - PAM-Modul fehlt

- Arbeitspaket: AP 4
- Fehler: pam_lastlog.so konnte nicht geladen werden.
- Analyse: Meldung im vorherigen Startprotokoll.
- Auswirkung: Anmeldung war weiterhin moeglich.
- Ursache: Noch nicht abschliessend untersucht.
- Status: Offen.

## Nachweise

- [Grafiktreiber](../screenshots/grafiktreiber.png)
- [GRUB-Aktualisierung](../screenshots/grub.aktualisierung.png)
- [Serverstart](../screenshots/serverstart.nomodeset.png)

Das Fehlerprotokoll wird im weiteren Projektverlauf
um weitere Fehlerfaelle ergaenzt.

## F01 - Erneuter Bootfehler am 15.12.2026

- Systemstart bleibt beim Laden der Treiber haengen.
- SSH-Verbindung endet mit Timeout.
- nomodeset ist in GRUB weiterhin vorhanden.
- Windows-Hypervisor und NEM-Modus sind aktiv.
- Snail Execution Mode wurde festgestellt.
- Kein alternativer Kernel vorhanden.
- Recovery-Modus mit Resume erfolgreich.
- SSH-Zugriff wiederhergestellt.

Status: Offen.
Recovery-Modus dient als temporaerer Workaround.
Die eigentliche Ursache ist noch nicht nachgewiesen.

## AP 6 - Bearbeitete Admin-Faelle

- AF01: Fehlende Schreibberechtigung - behoben.
- AF02: Unzulaessiger Buchhaltungszugriff - behoben.
- AF03: Neuer Mitarbeiter - erfolgreich integriert.

Die vollstaendige Analyse befindet sich in:
[AP06 Fehleranalyse](AP06_Fehleranalyse.md)

## F05 - Restore-Skript fehlgeschlagen

- Datum: 16.12.2026
- Arbeitspaket: AP 7
- Fehler: Wiederherstellung abgebrochen.
- Ursache: Inkompatible TAR-Optionen.
- Konflikt: --keep-old-files und --no-overwrite-dir.
- Analyse: Fehlermeldung und Restore-Log.
- Loesung: --no-overwrite-dir entfernt.
- Nachtest: Wiederherstellung erfolgreich.
- SHA-256-Pruefsumme identisch.
- Besitzer, Gruppe und Berechtigungen korrekt.
- Status: Behoben.

## AF07 - Geloeschte Datei wiederherstellen

- Testdatei gesichert und anschliessend geloescht.
- Wiederherstellung aus dem Backup durchgefuehrt.
- Dateiinhalt und Berechtigungen geprueft.
- Status: Erfolgreich abgeschlossen.

Weitere Details:
[AP07 Backup und Restore](AP07_Backup_Restore.md)

## F06 – Veraltetes Backup (AP9/AP10)

- Fehler: Tagesbericht meldet ein veraltetes Backup.
- Analyse: Zeitstempel und Backup-Protokoll kontrolliert.
- Ursache des zuvor verpassten Backups nicht eindeutig belegt.
- Lösung: Sicherung aktualisiert und Cron-Ausführung getestet.
- Nachtest: Backup-Status aktuell.
- Status: Sicherungszustand wiederhergestellt.

## F07 – SSH-Dienstausfall (AP10)

- Kontrolliert simulierter Ausfall.
- Ursache: SSH-Dienst und Socket gestoppt.
- Analyse: systemctl, Verbindungstest und Diensteüberwachung.
- Lösung: Dienst und Socket wieder gestartet.
- Nachtest: SSH-Verbindung erfolgreich.
- Status: Behoben.

## F08 – Fehlerhafter Cron-Pfad (AP10)

- Fehler: Skript wurde nicht gefunden.
- Ursache: Relativer Pfad bei abweichendem Arbeitsverzeichnis.
- Analyse: Cron-Testprotokoll ausgewertet.
- Lösung: Absoluten Skriptpfad verwendet.
- Nachtest: Speicherprüfung erfolgreich.
- Status: Behoben.

## F09 – Fehlgeschlagene SSH-Anmeldung (AP10)

- Kontrollierter Anmeldeversuch mit ungültigem Benutzer.
- Analyse: Journal und SSH-Audit.
- Maßnahme: Root- und Passwortanmeldung deaktiviert.
- Nachtest: Schlüsselanmeldung erfolgreich, Passwortanmeldung abgelehnt.
- Status: Sicherheitsprüfung erfolgreich.

## F10 – Unsichere Backup-Rechte (AP10)

- Fehler mit harmloser Testdatei simuliert.
- Ursache: Zu großzügige Zugriffsrechte.
- Lösung: Verzeichnis 700, Datei 600.
- Nachtest: Unberechtigter Zugriff verweigert.
- Status: Test erfolgreich; produktive Backups geschützt.

## F11 – Hohe Speicherbelegung (AP10)

- Kontrollierte Simulation mit 79, 80 und 100 Prozent.
- Analyse: Warnschwelle des Speicherskripts geprüft.
- Ergebnis: Warnungen ab 80 Prozent korrekt.
- Tatsächlicher Speicher wurde nicht künstlich gefüllt.
- Status: Überwachung erfolgreich getestet.

## F12 – Verpasste Cron-Ausführung (AP11)

- Datum: 19.12.2026.
- Fehler: Tagesbericht um 16:30 Uhr nicht erstellt.
- Analyse: Serverstart erst um 16:41 Uhr.
- Lösung: Backup und Tagesbericht manuell nachgeholt.
- Nachtest: Cron-Aufrufe und reguläres Backup erfolgreich.
- Einschränkung: Normale Cronjobs benötigen einen laufenden Server.

## Weiterführende Nachweise

- [AP9 Automatisierung](AP09_Automatisierung.md)
- [AP10 Betriebsstörungen](AP10_Betriebsstoerungen.md)
- [AP11 Qualitätssicherung](AP11_Qualitaetssicherung.md)

## F04 – Erfolgreicher Nachtest am 19.12.2026

- Ursache: Veralteter optionaler PAM-Eintrag in /etc/pam.d/login.
- Originalkonfiguration vor der Änderung gesichert.
- Ausschließlich den Eintrag pam_lastlog.so auskommentiert.
- Neue lokale Anmeldung um 17:13 Uhr erfolgreich.
- Ungültige Anmeldungen werden weiterhin abgelehnt.
- Keine erneute Fehlermeldung zum fehlenden Modul.
- Status: Behoben.

Quelle: https://bugs.launchpad.net/bugs/2060676
