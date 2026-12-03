# AP 2 - Ubuntu-Grundsystem einrichten

## 1. Virtuelle Maschine

- VM-Name: ubuntu-firmenserver
- Betriebssystem: Ubuntu Server 24.04.5 LTS
- Arbeitsspeicher: 4096 MB
- Prozessoren: 2
- Virtuelle Festplatte: 40 GB
- Netzwerkmodus: NAT
- IP-Adresse beim Test: 10.0.2.15

## 2. Grundkonfiguration

- Hostname: server01
- Administratorkonto: admin
- Administratorrechte über die sudo-Gruppe
- Systemaktualisierung durchgeführt
- SSH-Zugriff erfolgreich eingerichtet

## 3. Installierte Grundpakete

| Paket | Funktion |
|---|---|
| openssh-server | Fernverwaltung |
| curl | Datenübertragung |
| wget | Dateidownload |
| tree | Verzeichnisstruktur |
| nano | Texteditor |
| vim | Texteditor |
| htop | Systemüberwachung |
| net-tools | Netzwerkdiagnose |
| ufw | Firewall |
| cron | Zeitgesteuerte Aufgaben |
| git | Versionsverwaltung |
| tar | Archivierung |
| gzip | Komprimierung |

## 4. Fehleranalyse

Beim normalen Start der virtuellen Maschine
traten zunächst Bootprobleme auf.

Der Server konnte über den Recovery-Modus
gestartet und anschließend aktualisiert werden.

Vor dem Neustart wurde ein Sicherungspunkt erstellt.

Nach der Aktualisierung war ein normaler
Neustart erfolgreich. Die genaue ursprüngliche
Fehlerursache konnte nicht eindeutig bestimmt werden.

## 5. Funktionstest

- Hostname korrekt
- Administratorrechte erfolgreich getestet
- SSH-Dienst aktiv
- Cron-Dienst aktiv
- Keine fehlgeschlagenen Systemdienste
- Neustart erfolgreich
- SSH-Anmeldung nach Neustart erfolgreich

