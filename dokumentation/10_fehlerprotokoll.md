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
