# Backup und Restore

Die Sicherung der Firmendaten erfolgt automatisiert als
komprimiertes TAR-Archiv unter /backup/company/.

Die Archive sind durch restriktive Dateiberechtigungen geschützt.
Alte Sicherungen werden entsprechend der Aufbewahrungsregel bereinigt.

Für den Wiederherstellungstest wurde eine Testdatei gesichert,
gelöscht und anschließend wiederhergestellt.
Dateiinhalt, SHA256-Prüfsumme, Eigentümer, Gruppe und Berechtigungen
wurden kontrolliert.

[Ausführliche Backup- und Restore-Dokumentation](AP07_Backup_Restore.md)

[Backup-Automatisierung](AP09_Automatisierung.md)
