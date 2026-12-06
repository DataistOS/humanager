# HuMaNager: Next-gen file explorer.

Anatomical file explorer and storage daemon for the DataistOS ecosystem, organizing files under `~/5ec0ndbr41n` and syncing media through Upupa (`8090`) and the HuMaNager daemon (`8081`).

## Architecture

* **Core Daemon (Go, `:8081`)**: Builds and serves the anatomical tree (`anatomy_tree.json`), lists and creates directories, routes/classifies uploaded files, and returns normalized `relative_path` values.
* **Storage Layout (`~/5ec0ndbr41n`)**: Organizes files into anatomical branches (such as `biological_system/nervous_system/.../<A-Z>/<slug>__<id>/avatar.jpg`).
* **Upupa Sync Bridge (`:8090` + `UpupaBridgeService`)**: Receives multipart sync requests (`POST /api/v1/files/sync`), forwards files to HuMaNager, updates record fields (`avatarpath`), and cleans up temporary uploads.
* **Flutter Explorer**: Browses anatomical paths, inspects file locations, and triggers uploads or folder creation.

## Quick Run

```bash
# 1. Start HuMaNager daemon
cd core && go run ./cmd/daemon

# 2. Run Flutter frontend
flutter run -d linux