# Testprotokoll - XYZ GmbH

## 1. Ziel

Nachweis der korrekten Funktion des Firmenservers
durch nachvollziehbare technische Funktionstests.

## 2. Bisherige Funktionstests

| ID | AP | Test | Soll-Ergebnis | Ist-Ergebnis | Status |
|---|---|---|---|---|---|
| T01 | AP2 | Hostname | server01 | server01 | OK |
| T02 | AP2 | Administratorrechte | root via sudo | root | OK |
| T03 | AP2 | Grundpakete | Installiert | Installiert | OK |
| T04 | AP2 | Cron-Dienst | Aktiv | Aktiv | OK |
| T05 | AP3 | Gateway | Erreichbar | 0% Paketverlust | OK |
| T06 | AP3 | DNS | Namensaufloesung | Erfolgreich | OK |
| T07 | AP3 | SSH-Passwort | Anmeldung moeglich | Erfolgreich | OK |
| T08 | AP3 | SSH-Schluessel | Anmeldung moeglich | Erfolgreich | OK |
| T09 | AP3 | Firewall | Aktiv | Aktiv | OK |
| T10 | AP3 | SSH nach UFW | Erreichbar | Erfolgreich | OK |
| T11 | AP4 | Bash-Syntax | Fehlerfrei | Fehlerfrei | OK |
| T12 | AP4 | Gruppenerstellung | 5 Gruppen | 5 Gruppen | OK |
| T13 | AP4 | Benutzererstellung | 7 Benutzer | 7 Benutzer | OK |
| T14 | AP4 | Gruppenmitgliedschaften | Korrekt | Korrekt | OK |
| T15 | AP4 | Home-Verzeichnisse | 7 Verzeichnisse | 7 Verzeichnisse | OK |
| T16 | AP4 | Idempotenz | Keine doppelten Neuanlagen | Erfolgreich | OK |
| T17 | AP4 | Logging | Aktionen protokolliert | Erfolgreich | OK |
| T18 | AP4 | Neustart mit nomodeset | Normaler Systemstart | Erfolgreich | OK |
| T19 | AP4 | SSH nach Neustart | Anmeldung moeglich | Erfolgreich | OK |

## 3. Nachweise

- [Grundsystem](AP02_Grundsystem.md)
- [Netzwerk und SSH](AP03_Netzwerk_SSH.md)
- [Benutzer und Gruppen](AP04_Benutzer_Gruppen.md)
- [Screenshots](../screenshots/)
- [Benutzerverwaltungslog](../nachweise/logs/setup-users.log)

Das Testprotokoll wird mit jedem weiteren
Arbeitspaket erweitert.

## 4. Funktionstests AP 5

| ID | Test | Soll | Ist | Status |
|---|---|---|---|---|
| T20 | ACL-Installation | Installiert | Installiert | OK |
| T21 | Skriptsyntax | Fehlerfrei | Fehlerfrei | OK |
| T22 | Firmenordner | 5 Ordner | 5 Ordner | OK |
| T23 | Ordnerrechte | 2770 | 2770 | OK |
| T24 | Vertrieb eigener Ordner | Erlaubt | Erlaubt | OK |
| T25 | Vertrieb Buchhaltung | Verweigert | Verweigert | OK |
| T26 | IT Buchhaltung | Erlaubt | Erlaubt | OK |
| T27 | Praktikant Public | Erlaubt | Erlaubt | OK |
| T28 | Rechtevererbung | Korrekt | ACL-Vererbung bestaetigt | OK |
| T29 | Idempotenz | Unveraendert | Zwei Skriptlaeufe ohne Rechteaenderung | OK |


## 5. Funktionstests AP 6

| ID | Test | Soll | Ist | Status |
|---|---|---|---|---|
| T30 | Schreibrecht wiederherstellen | Erlaubt | Erlaubt | OK |
| T31 | Unzulaessigen Zugriff sperren | Verweigert | Verweigert | OK |
| T32 | Neuen Mitarbeiter erstellen | Erstellt | Erstellt | OK |
| T33 | Gruppenmitgliedschaft sales03 | Korrekt | Korrekt | OK |
| T34 | Vertriebszugriff sales03 | Erlaubt | Erlaubt | OK |
| T35 | Logging Benutzererstellung | Vorhanden | Vorhanden | OK |

## 6. Funktionstests AP 7

| ID | Test | Soll | Ist | Status |
|---|---|---|---|---|
| T36 | Backup-Skript Syntax | Fehlerfrei | Fehlerfrei | OK |
| T37 | Restore-Skript Syntax | Fehlerfrei | Fehlerfrei | OK |
| T38 | Backup-Erstellung | Archiv vorhanden | Vorhanden | OK |
| T39 | Backup-Berechtigungen | 600 | 600 | OK |
| T40 | Backup-Logging | Vorhanden | Vorhanden | OK |
| T41 | Restore nach Korrektur | Erfolgreich | Erfolgreich | OK |
| T42 | SHA-256-Pruefsumme | Identisch | Identisch | OK |
| T43 | Besitzer und Gruppe | sales01:sales | sales01:sales | OK |
| T44 | Wiederhergestellte Rechte | 660 und IT-ACL | Korrekt | OK |
| T45 | Alte Backups entfernen | Entfernt | Entfernt | OK |
| T46 | Aktuelle Backups erhalten | Vorhanden | Vorhanden | OK |

## 7. Funktionstests AP 8

| ID | Test | Soll | Ist | Status |
|---|---|---|---|---|
| T47 | Speicherstatus | Stimmt mit df ueberein | Korrekt | OK |
| T48 | Dienstestatus | Stimmt mit systemctl ueberein | Korrekt | OK |
| T49 | Erfolgreiche SSH-Logins | Anzeige | 7 erkannt | OK |
| T50 | SSH-Fehlversuche | Zaehler vorhanden | 0 erkannt | OK |
| T51 | SSH-Konfiguration | Ausgewertet | Ausgewertet | OK |
| T52 | Logbericht | Datei erstellt | Erstellt | OK |
| T53 | Speicherwarnung 79 Prozent | Keine Warnung | Keine Warnung | OK |
| T54 | Speicherwarnung 80 Prozent | Warnung | Warnung | OK |
| T55 | Speicherwarnung 81 Prozent | Warnung | Warnung | OK |

## 8. Funktionstests AP9

| ID | Test | Soll | Ist | Status |
|---|---|---|---|---|
| T56 | Bereinigung im Testmodus | Keine Loeschung | Keine Loeschung | OK |
| T57 | Automatische Dateibereinigung | Alte Testdateien entfernt | Erfolgreich | OK |
| T58 | Veraltetes Backup | Warnung | Warnung erkannt | OK |
| T59 | Automatisches Cron-Backup | Archiv erstellt | Archiv erstellt | OK |
| T60 | Aktuelles Backup | Positiver Bericht | OK gemeldet | OK |

[Nachweise AP9](AP09_Automatisierung.md)

## 9. Funktionstests AP10

| ID | Test | Soll | Ist | Status |
|---|---|---|---|---|
| T61 | SSH-Dienst stoppen | Inaktiv | Inaktiv | OK |
| T62 | SSH-Verbindung bei Ausfall | Verbindung scheitert | Abgelehnt | OK |
| T63 | Dienstueberwachung | Ausfall erkannt | Warnung | OK |
| T64 | SSH wiederherstellen | Dienst erreichbar | Erfolgreich | OK |
| T65 | Relativer Cron-Pfad | Fehler erkannt | Datei nicht gefunden | OK |
| T66 | Absoluter Cron-Pfad | Skript erfolgreich | Erfolgreich | OK |
| T67 | Fehlgeschlagener SSH-Login | Protokolliert | Protokolliert | OK |
| T68 | SSH-Sicherheitsaudit | Fehlversuch erkannt | Erkannt | OK |
| T69 | SSH-Schluesselanmeldung | Anmeldung moeglich | Erfolgreich | OK |
| T70 | SSH-Passwortanmeldung | Abgelehnt | Abgelehnt | OK |
| T71 | Backup-Berechtigungen | Fremdzugriff verweigert | Verweigert | OK |
| T72 | Simulierter voller Speicher | Warnung | Warnung bei 100 Prozent | OK |

[Nachweise AP10](AP10_Betriebsstoerungen.md)

## 10. Abschlusspruefungen AP11

| ID | Test | Soll | Ist | Status |
|---|---|---|---|---|
| T73 | Bash-Syntaxpruefung | Keine Syntaxfehler | 10 von 10 Skripten OK | OK |
| T74 | Systemdienste und Firewall | Aktiv | Aktiv | OK |
| T75 | Manuelles Abschlussbackup | Archiv erstellt | Erfolgreich | OK |
| T76 | Aktualisierter Tagesbericht | Backup aktuell | OK gemeldet | OK |
| T77 | SHA256-Skriptvergleich | Identische Inhalte | 10 von 10 identisch | OK |
| T78 | Cron-Logbericht | Bericht erstellt | Erfolgreich | OK |
| T79 | Cron-Bereinigung im Testmodus | Keine Loeschung | 0 Dateien geloescht | OK |
| T80 | Cron-Tagesbericht | Bericht erstellt | Erfolgreich | OK |
| T81 | Regulaeres Cron-Backup | Archiv erstellt | 17 Uhr erfolgreich | OK |
| T82 | Regulaere Cron-Speicherpruefung | Aufruf protokolliert | 17 Uhr protokolliert | OK |
| T83 | PAM-Konsolenanmeldung | Erfolgreich | Erfolgreich | OK |
| T84 | PAM-Fehlermeldung | Keine erneute Meldung | Keine Meldung | OK |
