# Logauswertung und Systemüberwachung

Die Systemüberwachung umfasst Speicherbelegung, Systemdienste,
Firewall, SSH-Anmeldungen und Backup-Status.

Die Speicherüberwachung warnt ab 80 Prozent Belegung.
Das Verhalten wurde mit simulierten Grenzwerten getestet.

Administrationsprotokolle und Berichte werden unter
/var/log/company-admin/ abgelegt.
Der Tagesbericht fasst die Prüfergebnisse und den Sicherungsstatus
für die Administration zusammen.

SSH-Fehlversuche werden protokolliert und durch das Audit ausgewertet.

[Systemzustand und Logs](AP08_Systemzustand_Logs.md)

[Administrator-Tagesbericht](AP09_Automatisierung.md)

[Betriebsstörungen](AP10_Betriebsstoerungen.md)
