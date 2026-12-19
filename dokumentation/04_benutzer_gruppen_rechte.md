# Benutzer, Gruppen und Berechtigungen

Die Benutzerverwaltung orientiert sich an einer Unternehmensstruktur.

Abteilungsgruppen:

- it
- sales
- accounting
- management
- employees (gemeinsame Mitarbeitergruppe)

Die Firmenverzeichnisse erhalten gruppenbasierte Zugriffsrechte.
Setgid sorgt für die Gruppenvererbung in Unterverzeichnissen.
Standard-ACLs ermöglichen die Vererbung zusätzlicher Rechte,
insbesondere für die IT-Abteilung.

Abteilungsordner verwenden grundsätzlich Berechtigungen 2770.
Der Backup-Ordner ist ausschließlich für root zugänglich (700).

Rechtevererbung und wiederholbare Ordnerkonfiguration wurden
in AP11 erfolgreich getestet.

[Benutzer und Gruppen](AP04_Benutzer_Gruppen.md)

[Firmenordner und Rechte](AP05_Firmenordner_Rechte.md)

[Qualitätssicherung](AP11_Qualitaetssicherung.md)
