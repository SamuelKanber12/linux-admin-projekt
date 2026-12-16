# AP 8 - Systemzustand und Logauswertung

## 1. Zielsetzung

Der Unternehmensserver wird auf Speicherplatz,
Dienstestatus und sicherheitsrelevante Ereignisse
ueberwacht.

## 2. Speicherueberwachung

Skript: check-disk.sh
Logdatei: disk.log

Ergebnisse:
- Gesamtspeicher: 19 GiB
- Belegt: 6,9 GiB
- Verfuegbar: 11 GiB
- Auslastung: 40 Prozent
- Warnschwelle: 80 Prozent

Die Warnschwelle wurde mit simulierten
Auslastungen von 79, 80 und 81 Prozent
erfolgreich getestet.

## 3. Diensteueberwachung

Skript: check-services.sh
Logdatei: services.log

Gepruefte Dienste:
- SSH: aktiv
- Cron: aktiv
- UFW: aktiv

Die Ergebnisse stimmen mit systemctl ueberein.

## 4. SSH-Sicherheitsaudit

Skript: ssh-audit.sh
Logdatei: ssh-audit.log
Auswertungszeitraum: 24 Stunden

Ergebnisse:
- Erfolgreiche Anmeldungen: 7
- Protokollierte Fehlversuche: 0
- PermitRootLogin: without-password
- PasswordAuthentication: yes

Die SSH-Konfiguration bietet weiteres
Verbesserungspotenzial. Die Absicherung
erfolgt in AP 9.

## 5. Logbericht

Skript: log-report.sh

Der Bericht fasst Systemmeldungen,
SSH-Ereignisse, Benutzer und Dienste zusammen.

Ein datierter Bericht wurde erfolgreich erstellt.

## 6. Nachweise

Die Logdateien wurden auf den lokalen Rechner
uebertragen.

## 7. Fazit

Alle vier Skripte wurden installiert und
praktisch ausgefuehrt. Die Speicherwarnung
funktioniert an der vorgesehenen Schwelle.

## Screenshot-Nachweise

- [AP08_01_Speicherprüfung.png](../screenshots/AP08_01_Speicherprüfung.png)
- [AP08_02_Dienstprüfung.png](../screenshots/AP08_02_Dienstprüfung.png)
- [AP08_03_SSHAudit.png](../screenshots/AP08_03_SSHAudit.png)
- [AP08_04_Logbereich.png](../screenshots/AP08_04_Logbereich.png)
- [AP08_05_Speicherwarnung.png](../screenshots/AP08_05_Speicherwarnung.png)
