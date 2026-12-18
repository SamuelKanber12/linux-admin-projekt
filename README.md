# 🖥️ Linux-Systemadministration – XYZ GmbH

![Status](https://img.shields.io/badge/Status-In_Entwicklung-orange)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04_LTS-E95420)
![Bash](https://img.shields.io/badge/Bash-Automatisierung-green)
![Git](https://img.shields.io/badge/Git-Versionsverwaltung-blue)
![SSH](https://img.shields.io/badge/SSH-Remote_Administration-blue)

Praxisorientiertes Linux-Systemadministrationsprojekt
zur Einrichtung, Verwaltung, Absicherung und
Automatisierung eines Unternehmensservers.

---

## 📚 Inhaltsverzeichnis

- [Projektübersicht](#projektübersicht)
- [Systemarchitektur](#systemarchitektur)
- [Technologie-Stack](#technologie-stack)
- [Funktionen](#funktionen)
- [Repository-Struktur](#repository-struktur)
- [Benutzerverwaltung](#benutzerverwaltung)
- [Sicherheitskonzept](#sicherheitskonzept)
- [Qualitätssicherung](#qualitätssicherung)
- [Fehleranalyse](#fehleranalyse)
- [Dokumentation](#dokumentation)
- [Screenshots](#screenshots)
- [Projektfortschritt](#projektfortschritt)
- [Lernziele](#lernziele)

---

## Projektübersicht

Ziel des Projekts ist der Aufbau eines zentralen
Linux-Unternehmensservers für die fiktive XYZ GmbH.

Der Server soll typische administrative Aufgaben
eines Unternehmens zuverlässig abbilden.

Hierzu gehören Benutzerverwaltung, Zugriffsrechte,
Datensicherung, Überwachung, Automatisierung
und strukturierte Fehlerdiagnose.

## Systemarchitektur

| Komponente | Konfiguration |
|---|---|
| Hostsystem | Windows 11 |
| Virtualisierung | Oracle VirtualBox |
| Gastbetriebssystem | Ubuntu Server 24.04.5 LTS |
| Hostname | server01 |
| Arbeitsspeicher | 4 GB |
| Prozessoren | 2 |
| Virtuelle Festplatte | 40 GiB |
| Netzwerk | NAT |
| Server-IP beim Test | 10.0.2.15/24 |
| Gateway | 10.0.2.2 |
| SSH-Port | 22 |
| Host-Port | 2222 |
| Administration | SSH und PowerShell |
| Entwicklungsumgebung | WSL Ubuntu |

## Technologie-Stack

| Technologie | Einsatzbereich |
|---|---|
| Ubuntu Server | Serverbetriebssystem |
| Bash | Automatisierung |
| CSV | Benutzer- und Gruppendaten |
| OpenSSH | Fernadministration |
| ED25519 | SSH-Authentifizierung |
| SCP | Dateiübertragung |
| UFW | Firewall |
| Git | Versionsverwaltung |
| GitHub | Repository-Verwaltung |
| Markdown | Technische Dokumentation |
| Cron | Geplante Automatisierung |
| TAR und GZIP | Geplante Datensicherung |
| POSIX ACL | Geplante Zugriffsrechte |

## Funktionen

### Bereits umgesetzt

- Installation und Konfiguration von Ubuntu
- Netzwerkverbindung und DNS
- SSH-Fernadministration
- ED25519-Schlüsselauthentifizierung
- Firewall-Konfiguration
- CSV-basierte Benutzerverwaltung
- Automatische Gruppenerstellung
- Automatische Erstellung von Home-Verzeichnissen
- Idempotente Neuanlage von Benutzern und Gruppen
- Protokollierung mit Zeitstempeln
- Git-basierte Versionsverwaltung

### Geplante Erweiterungen

- Abteilungsspezifische Firmenordner
- POSIX- und ACL-Berechtigungen
- Automatisierte Backups
- Wiederherstellung von Daten
- Systemüberwachung
- Automatisierte Cronjobs
- Logauswertung
- Sicherheitsoptimierung

## Repository-Struktur

    linux-admin-projekt/
    ├── daten/
    ├── dokumentation/
    ├── konfiguration/
    ├── nachweise/
    │   └── logs/
    ├── praesentation/
    ├── screenshots/
    ├── skripte/
    └── README.md

## Benutzerverwaltung

Die Benutzerverwaltung erfolgt automatisiert
über ein Bash-Skript und zwei CSV-Dateien.

- [Gruppendaten](daten/groups.csv)
- [Benutzerdaten](daten/users.csv)
- [Setup-Skript](skripte/setup-users.sh)
- [Ausführungsprotokoll](nachweise/logs/setup-users.log)

| Gruppe | Abteilung |
|---|---|
| it | IT-Abteilung |
| sales | Vertrieb |
| accounting | Buchhaltung |
| management | Geschäftsführung |
| employees | Mitarbeiter |

Aktuell wurden fünf Gruppen und acht
Benutzer erfolgreich eingerichtet.

## Sicherheitskonzept

- SSH-Schlüssel mit Passphrase
- Aktive UFW-Firewall
- Eingehende Verbindungen standardmäßig blockiert
- Administration über sudo
- Abteilungsbezogene Gruppenmitgliedschaften

Die SSH-Passwortanmeldung ist derzeit
noch aktiviert. Weitere Maßnahmen zur
Systemhärtung folgen im Projektverlauf.

## Qualitätssicherung

Die technischen Funktionen werden durch
strukturierte Soll-Ist-Tests überprüft.

Aktueller Stand:

- 55 Testeinträge bis AP8 (53 bestanden, 2 offen), AP9-Tests separat dokumentiert
- 52 importierte Screenshot-Nachweise
- Protokollierte Skriptausführungen
- Erfolgreicher Wiederholungstest der Benutzerverwaltung

[Zum Testprotokoll](dokumentation/09_testprotokoll.md)

## Fehleranalyse

Aufgetretene Betriebsstörungen und
Konfigurationsfehler werden nachvollziehbar
dokumentiert.

Bisherige Fehlerfälle:

- Startprobleme der virtuellen Maschine
- Fehlgeschlagene SSH-Verbindung
- Fehlerhafte GRUB-Konfiguration
- Fehlendes PAM-Modul (Untersuchung offen)

[Zum Fehlerprotokoll](dokumentation/10_fehlerprotokoll.md)

## Dokumentation

| Arbeitspaket | Dokumentation |
|---|---|
| AP 1 | [Projektplanung](dokumentation/00_projektplanung.md) |
| AP 2 | [Ubuntu-Grundsystem](dokumentation/AP02_Grundsystem.md) |
| AP 3 | [Netzwerk und SSH](dokumentation/AP03_Netzwerk_SSH.md) |
| AP 4 | [Benutzer und Gruppen](dokumentation/AP04_Benutzer_Gruppen.md) |
| AP 5 | [Firmenordner und Zugriffsrechte](dokumentation/AP05_Firmenordner_Rechte.md) |
| AP 6 | [Benutzer- und Rechtefehler](dokumentation/AP06_Fehleranalyse.md) |
| AP 7 | [Backup und Restore](dokumentation/AP07_Backup_Restore.md) |
| AP 8 | [Systemzustand und Logs](dokumentation/AP08_Systemzustand_Logs.md) |
| AP 9 | [Automatisierung und Sicherheit](dokumentation/AP09_Automatisierung.md) |
| AP 10 | [Betriebsstörungen und Fehleranalyse](dokumentation/AP10_Betriebsstoerungen.md) |

## Screenshots

### Firewall-Konfiguration

![Firewall](screenshots/firewall_aktiv.png)

### Benutzer und Gruppen – Funktionstest

![Funktionstest](screenshots/gruppen.funktionstest.png)

### Idempotenz und Logging

![Idempotenz](screenshots/idempotenz.logging.png)

[Alle Screenshots anzeigen](screenshots/)

## Projektfortschritt

- [x] AP 1 – Projektstart und Planung
- [x] AP 2 – Ubuntu-Grundsystem
- [x] AP 3 – Netzwerk und SSH
- [x] AP 4 – Benutzer und Gruppen
- [ ] AP 5 – Firmenordner und Rechte (umgesetzt, Abschlusskontrolle offen)
- [x] AP 6 – Benutzer- und Rechtefehler
- [x] AP 7 – Backup und Restore
- [x] AP 8 – Systemzustand und Logs
- [x] AP 9 – Automatisierung und Sicherheit
- [x] AP 10 – Betriebsstörungen
- [ ] AP 11 – Qualitätssicherung
- [ ] AP 12 – Abschlusspräsentation

*Fortschritt: 10 von 12 technisch umgesetzt (AP 5 Abschlusskontrolle offen)*

## Lernziele

- Linux-Systemadministration
- Bash-Scripting
- Netzwerkadministration
- Benutzer- und Rechteverwaltung
- IT-Sicherheit
- Backup-Strategien
- Fehleranalyse und Troubleshooting
- Technische Dokumentation
- Versionsverwaltung mit Git

---

## Autor

Samuel Kanber

Linux-Systemadministrationsprojekt
