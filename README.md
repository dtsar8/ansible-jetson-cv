# ansible-jetson-cv

Status: geplant (Skelett, erster Commit).

Ansible-Profil für Jetson Orin Nano unter JP5/JP6: Netzwerk (DHCP/statisch), Docker + NVIDIA-Runtime, CV-Stack (OpenCV, gepinnte ONNX Runtime), GPU-Smoke-Test.

Demo-Ziel: Anwesenheitszählung auf aufgezeichnetem Testvideo (keine Gesichtserkennung, keine Videoaufbewahrung) auf der echten Platine. Rollen funktionieren auch ohne optionale rde-host-Integration.

Nacheiskriterien für v1: Lint/Syntax in CI, --check/Apply-Log auf JP6-Platine, CV-Smoke-Ausgabe.

Das Demo beginnt mit simulierten Knoten in Docker; echte Raspberry-Pi-Knoten folgen später.

---

## English (additional)

Status: planned (skeleton, first commit). See the German section above for scope and evidence criteria; the English summary follows the same structure (scope, CI stages, evidence criteria before any v1 claim).
