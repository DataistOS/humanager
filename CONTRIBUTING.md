# Contributing to HuMaNager

Contributions to **HuMaNager** are welcome. Please follow these short guidelines when submitting changes.

## Workflow

1. Fork the repository and create a branch from `heuristic` (e.g., `feat/...` or `fix/...`).
2. Keep changes focused and aligned with the anatomical storage layout (`~/5ec0ndbr41n`) and Upupa (`8090`) / HuMaNager (`8081`) sync flow.
3. Verify both the Go daemon (`core/`) and the Flutter app locally before opening a pull request.

## Conventions

* **Commits**: Use Conventional Commits in English (for example: `feat(core): ...`, `fix(explorer): ...`).
* **Paths & Config**: Keep storage paths slash-normalized and consistent with `core/configs/anatomy_tree.json` and routing rules.
* **Pull Requests**: Include a brief summary of what changed and how you tested it.