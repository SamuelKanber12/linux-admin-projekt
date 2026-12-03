# AP 3 - Netzwerk und SSH

## 1. Netzwerkkonfiguration

- Hostname: server01
- Netzwerkmodus: NAT
- Netzwerkschnittstelle: enp0s3
- IPv4-Adresse: 10.0.2.15/24
- Gateway: 10.0.2.2
- Adressvergabe: DHCP
- SSH-Port: 22
- Portweiterleitung: 127.0.0.1:2222 auf 10.0.2.15:22

## 2. Begründung der Netzwerkvariante

NAT wurde gewählt, damit der Server unabhängig
vom verwendeten WLAN erreichbar bleibt und nicht
direkt im lokalen Netzwerk verfügbar ist.

Bei einer Netzwerkbrücke würde der Server eine
Adresse aus dem jeweiligen lokalen Netzwerk erhalten.

## 3. SSH-Konfiguration

- OpenSSH installiert
- SSH-Passwortanmeldung erfolgreich getestet
- ED25519-Schlüsselpaar unter Windows erstellt
- Privater Schlüssel verbleibt auf dem Client
- Öffentlicher Schlüssel auf dem Server hinterlegt
- Schlüssel durch Passphrase geschützt
- SSH-Schlüsselanmeldung erfolgreich getestet

## 4. Dateiberechtigungen

- ~/.ssh: 700
- ~/.ssh/authorized_keys: 600
- Eigentümer: admin

## 5. Firewall

- UFW aktiviert
- Automatischer Start aktiviert
- Eingehende Verbindungen standardmäßig blockiert
- Ausgehende Verbindungen erlaubt
- SSH über Port 22 TCP erlaubt

## 6. Sicherheitsbewertung

Die Schlüsselanmeldung bietet gegenüber der
Passwortanmeldung einen besseren Schutz gegen
das Erraten von Zugangsdaten.

Die Passwortanmeldung ist weiterhin aktiviert.
Für einen Produktivserver wird empfohlen, diese
nach erfolgreichem Schlüsseltest zu deaktivieren.

Der direkte Root-Login ist ohne Passwort erlaubt,
beispielsweise über einen autorisierten Schlüssel.
Für einen Produktivserver sollte der direkte
Root-Login vollständig deaktiviert werden.

Sudo-Rechte dürfen nur berechtigte Administratoren
erhalten, da damit systemweite Änderungen
durchgeführt werden können.

## 7. Funktionstests

| Test | Erwartung | Ergebnis | Status |
|---|---|---|---|
| Gateway | Erreichbar | 0 Prozent Paketverlust | OK |
| DNS | Namensauflösung | Erfolgreich | OK |
| SSH-Passwort | Anmeldung möglich | Erfolgreich | OK |
| SSH-Key | Anmeldung möglich | Erfolgreich | OK |
| Firewall | Aktiv | Active | OK |
| SSH nach UFW | Anmeldung möglich | Erfolgreich | OK |
| SSH-Konfiguration | Fehlerfrei | Fehlerfrei | OK |

