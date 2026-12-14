# Changelog

Only the newest version is published, on the [releases page](../../releases/latest). Update by running the installer again.

## [0.1.1] - 2026-12-14

### Changed
- Updated multi-resolution Windows application icon (`icons/icon.ico`) and Tauri bundle icon configuration.
- Rebuilt all platform binaries (macOS, Windows, Linux).

## [0.1.0] - 2026-12-07

### Added
- `wfai-cli export`: log in to a Workforce AI Security tenant through a visible Chrome (no API key), confirm the tenant, and save events (access, chats, agents), Risk Posture, Inventory, Deployment Status and Discovery (applications, MCP servers) to `exported/<tenant>/<timestamp>/` as JSON / JSON Lines.
- `wfai-cli login`: check login and tenant only.
- `wfai-cli ui` (macOS and Windows): built-in viewer with tenant/time tree, charts, cross-filtering, search, sort, record details and CSV / JSONL export.
