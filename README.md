# ansible-jetson-cv

Status: Rollen und Molecule (generische Rollen) umgesetzt und CI-geprüft (GitHub Actions Run 52551938921, lokales GitLab Pipeline 11 auf Jetson — jeweils lint-syntax + molecule success); hardwaregebundene Rollen zusätzlich live auf der JP6-Platine zu verifizieren.

Ansible-Profil für Jetson Orin Nano unter JP5/JP6: Netzwerk (DHCP/statisch), Docker + NVIDIA-Runtime, CV-Stack (OpenCV, gepinnte ONNX Runtime), GPU-Smoke-Test.

Demo-Ziel: Anwesenheitszählung auf aufgezeichnetem Testvideo (keine Gesichtserkennung, keine Videoaufbewahrung) auf der echten Platine. Rollen funktionieren auch ohne optionale rde-host-Integration.

Nacheiskriterien für v1: Lint/Syntax in CI, --check/Apply-Log auf JP6-Platine, CV-Smoke-Ausgabe.

## Schnellstart

```bash
python3 -m venv .venv && . .venv/bin/activate
make setup
# Inventar-Adressen (192.0.2.21/22, RFC-5737-Beispiele) durch die echten Platinen ersetzen
make syntax
make molecule   # generische Rollen in Docker; braucht laufenden Docker-Daemon
ansible-playbook --check -i inventories/dev/hosts.ini site.yml  # Live-Check nur auf der echten Platine sinnvoll
```

## Glossar: JP5 und JP6

| Begriff | Bedeutung | Erkennung |
|---|---|---|
| JP5 | JetPack 5, L4T R35.x | `/etc/nv_tegra_release` Major `35` |
| JP6 | JetPack 6, L4T R36.x | `/etc/nv_tegra_release` Major `36` |

Inventargruppen: `jetson_jp5`, `jetson_jp6` (Major per `group_vars/jetson_jp*.yml` erzwungen, wenn gesetzt).
Die v1-Evidenz (Live-Check) ist für die JP6-Platine vorgesehen; eine JP5-Platine ist dafür nicht erforderlich.

## Herkunft und Sync der Rollen

`network` und `monitoring` sind aus `ansible-building-fleet` portiert (abweichende Dateinamen/IPs, Monitoring ohne Collector-Konfig). Bugfixes werden in beiden Repos nachgezogen oder als Issue vermerkt; ein gemeinsames Collection ist für zwei kleine Rollen zu schwer.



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
