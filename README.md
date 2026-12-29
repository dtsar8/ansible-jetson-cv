# ansible-jetson-cv

Status: geplant (Skelett, erster Commit).

Ansible-Profil für Jetson Orin Nano unter JP5/JP6: Netzwerk (DHCP/statisch), Docker + NVIDIA-Runtime, CV-Stack (OpenCV, gepinnte ONNX Runtime), GPU-Smoke-Test.

Demo-Ziel: Anwesenheitszählung auf aufgezeichnetem Testvideo (keine Gesichtserkennung, keine Videoaufbewahrung) auf der echten Platine. Rollen funktionieren auch ohne optionale rde-host-Integration.

Nacheiskriterien für v1: Lint/Syntax in CI, --check/Apply-Log auf JP6-Platine, CV-Smoke-Ausgabe.

Das Demo beginnt mit simulierten Knoten in Docker; echte Raspberry-Pi-Knoten folgen später.

---

## Abgrenzung: Bootstrap und Konfiguration

| Phase | Wer macht was | Ergebnis |
|---|---|---|
| 0 Bootstrap | JetPack-Installation auf der Platine (separater Schritt, nicht Teil dieses Playbooks) | Bootfähiges L4T-System mit SSH |
| 1 Konfiguration | Dieses Ansible-Playbook: Netzwerk (DHCP/statisch), Benutzer, Docker+NVIDIA-Runtime, CV-Stack, Monitoring | Reproduzierbar eingerichtete Platine, per CI geprüft (Lint/Syntax) und auf der JP6-Platine per `--check`/Apply verifiziert |

Kurz: Ansible richtet die Umgebung ein; die Erstinstallation des Betriebssystems ist ein vorgelagerter Bootstrap-Schritt.

---

## English (additional)

Status: planned (skeleton, first commit). See the German section above for scope and evidence criteria; the English summary follows the same structure (scope, CI stages, evidence criteria before any v1 claim).

Scope split: JetPack bootstrap (Phase 0, separate) vs. Ansible configuration (Phase 1, this repo).
