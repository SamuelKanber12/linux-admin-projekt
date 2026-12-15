# AP 4 - Benutzer und Gruppen

## 1. Gruppenkonzept

| Gruppe | Abteilung | Zweck |
|---|---|---|
| it | IT | Technische Verwaltung |
| sales | Vertrieb | Kunden und Angebote |
| accounting | Buchhaltung | Finanzdaten |
| management | Geschäftsführung | Unternehmensleitung |
| employees | Mitarbeiter | Gemeinsame Ressourcen |

## 2. Benutzerkonzept

Die Benutzer erhalten eine Hauptgruppe entsprechend
ihrer Abteilung. Zusätzlich gehören alle Mitarbeiter
zur Gruppe employees.

Der Praktikant gehört ausschließlich zur Gruppe
employees.

## 3. Begründung

Die Trennung nach Abteilungen ermöglicht eine
gezielte Vergabe von Zugriffsrechten.

Sensible Unternehmensdaten werden dadurch vor
unberechtigten Zugriffen geschützt.

Die CSV-basierte Benutzerverwaltung ermöglicht
eine zentrale, automatisierte und wiederholbare
Erstellung von Benutzern und Gruppen.

## 4. Automatisierte Benutzerverwaltung

Das Bash-Skript setup-users.sh verarbeitet die
Dateien groups.csv und users.csv.

Es erstellt Gruppen, Benutzer und Home-Verzeichnisse
und weist die entsprechenden Gruppenmitgliedschaften zu.

Bereits vorhandene Konten werden erkannt.
Es werden keine Standardpasswoerter vergeben.

## 5. Installation auf dem Server

- CSV-Dateien: /opt/company/data/
- Skript: /opt/company/scripts/setup-users.sh
- Logdatei: /var/log/company-admin/setup-users.log
- Dateiuebertragung mittels SCP
- Ausfuehrung mit sudo

## 6. Funktionstests

| Test | Ergebnis |
|---|---|
| Bash-Syntax | Erfolgreich |
| Erstellung der 5 Gruppen | Erfolgreich |
| Erstellung der 7 Benutzer | Erfolgreich |
| Hauptgruppen | Korrekt |
| Zusatzgruppen | Korrekt |
| Home-Verzeichnisse | Vorhanden |

## 7. Idempotenz und Logging

Das Skript erkennt bereits vorhandene Benutzer
und Gruppen und verhindert doppelte Neuanlagen.

Alle Aktionen werden mit Zeitstempel protokolliert.
Die erneute Ausfuehrung dient als Idempotenztest.

## 8. Fehleranalyse

Beim Start der virtuellen Maschine traten
erneut Bootprobleme auf.

Die Systemprotokolle zeigten Fehlermeldungen
des virtuellen Grafiktreibers vmwgfx.

Der Wechsel auf VBoxSVGA allein brachte
keine Verbesserung.

Durch den Kernelparameter nomodeset konnte
Ubuntu erfolgreich gestartet werden.

Der Parameter wurde dauerhaft in
/etc/default/grub hinterlegt.

Anschliessend wurde die GRUB-Konfiguration
mit update-grub aktualisiert.

Der anschliessende Neustart und der SSH-Zugriff
waren erfolgreich.

Die genaue technische Fehlerursache konnte
nicht abschliessend bestimmt werden.

Eine PAM-Fehlermeldung im vorherigen Startprotokoll
bleibt zur weiteren Untersuchung offen.

## 9. Abschliessender Idempotenztest

Die zweite Skriptausfuehrung war erfolgreich.
Alle 5 Gruppen und 7 Benutzer wurden erkannt.
Es erfolgten keine doppelten Neuanlagen.

Nachweise:
- [Idempotenztest](../screenshots/idempotenz.logging.png)
- [Logdatei](../nachweise/logs/setup-users.log)
