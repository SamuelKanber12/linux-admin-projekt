# SSH-Zugriff und Sicherheit

Der administrative Fernzugriff erfolgt mit einem ED25519-Schlüssel.
Der private Schlüssel verbleibt auf dem Client und ist durch eine
Passphrase geschützt.

Die SSH-Konfiguration wurde zusätzlich gehärtet:

- PermitRootLogin no
- PubkeyAuthentication yes
- PasswordAuthentication no
- KbdInteractiveAuthentication no

Die Firewall UFW ist aktiviert. Eingehende Verbindungen werden
standardmäßig verweigert; SSH ist ausdrücklich erlaubt.

Die Schlüsselanmeldung sowie die Ablehnung der Passwortanmeldung
wurden praktisch überprüft.

[SSH-Grundkonfiguration](AP03_Netzwerk_SSH.md)

[Sicherheit und Fehlertests](AP10_Betriebsstoerungen.md)
