# Contributing

## Local gate

```bash
make setup   # installs pinned tools (prefer a venv)
make ci      # lint + syntax + molecule (generic roles only)
```

## Rules

- Hardware-bound roles (docker_nvidia, cv_stack) are syntax/lint-checked; their live verification happens on a real Jetson board (--check/apply log), not in Molecule containers.
- `jetson_detect` must stay usable in containers via the `jetson_detect_release_file` fixture override.
- CI calls only Makefile targets. Update CHANGELOG.md for user-visible changes.
