# Systemaufbau

Das Projekt verwendet einen virtualisierten Ubuntu-24.04-LTS-Server
mit dem Hostnamen server01. Die virtuelle Maschine wird mit
VirtualBox betrieben.

Die Administration erfolgt über SSH vom Windows-Host.
Die lokale Projektverwaltung und Git-Versionierung erfolgen
getrennt davon in Ubuntu unter WSL.

- Server: server01
- VM-Netzwerk: NAT
- Server-IP: 10.0.2.15
- SSH-Port auf dem Server: 22
- Weitergeleiteter Host-Port: 2222

[Installation und Grundsystem](AP02_Grundsystem.md)

[Netzwerk und SSH](AP03_Netzwerk_SSH.md)
