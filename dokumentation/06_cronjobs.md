# Automatisierung mit Cron

Die geplanten Aufgaben werden über die Root-Crontab ausgeführt.

| Zeitplan | Aufgabe |
|---|---|
| Täglich 17:00 Uhr | Backup |
| Täglich 16:30 Uhr | Administrator-Tagesbericht |
| Jede volle Stunde | Speicherprüfung |
| Freitag 18:00 Uhr | Log-Bericht |
| Freitag 19:00 Uhr | Dateibereinigung |

Absolute Skriptpfade vermeiden Fehler durch verschiedene
Arbeitsverzeichnisse.

Alle fünf geplanten Aufrufe wurden am 19.12.2026 nachgewiesen.
Die Bereinigung wurde dabei ohne Löschung im Testmodus geprüft.

Bei ausgeschalteter VM können reguläre Cron-Aufgaben verpasst werden.

[Cron-Konfiguration](../konfiguration/AP09-root-crontab.txt)

[Automatisierung](AP09_Automatisierung.md)

[Abschlussprüfung](AP11_Qualitaetssicherung.md)
