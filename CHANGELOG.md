# Changelog

## [Unreleased]

### Added
- Rollen: jetson_detect (L4T-Major aus nv_tegra_release), network (DHCP/statisch), docker_nvidia, cv_stack (venv + Smoke-Test), monitoring.
- site.yml, dev-Inventar JP5/JP6, group_vars je Generation.
- Molecule-Szenario (generische Rollen mit Release-Fixture), Makefile-Gate.
- GitHub Actions + lokales GitLab CI über Makefile-Ziele (lint-syntax, molecule).

### Planned / not yet verified on hardware
- Live-Check/Apply auf der JP6-Platine und CV-Smoke-Ausgabe auf echter Hardware.
