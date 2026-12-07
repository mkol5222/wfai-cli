# wfai-cli

Key-less export and viewer for **Workforce AI Security (WFAI)** tenant data, in one small executable.

You log in to the Infinity Portal yourself (SSO / MFA) in a visible Chrome window, confirm the tenant, and `wfai-cli` reads the data with that browser session. **No API key, token or cookie is read, stored or printed.** Output is plain JSON / JSON Lines, ready for reporting or AI processing.

```text
wfai-cli export              # events, Risk Posture, Inventory, Deployment, Discovery  ->  ./exported/<tenant_id>/<timestamp>/
wfai-cli export --days 7 --sections events,risk-posture
wfai-cli login               # only check login + tenant
wfai-cli ui                  # browse ./exported: tables, charts, cross-filtering, search, CSV export
```

## Install

Installs the release pinned in the script (currently **v0.1.0**), verified against `SHA256SUMS`.

### macOS & Linux

```bash
curl -fsSL https://raw.githubusercontent.com/mkol5222/wfai-cli/main/install.sh | bash
```

Installs to `~/.local/bin/wfai-cli` (override with `INSTALL_DIR=/path`).

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/mkol5222/wfai-cli/main/install.ps1 | iex
```

Installs to `%LOCALAPPDATA%\wfai-cli\wfai-cli.exe`, adds it to your user `PATH`.

### Manual download

From the [latest release](https://github.com/mkol5222/wfai-cli/releases/latest) (`SHA256SUMS` included):

| Platform | Architecture | Asset | `ui` viewer |
|---|---|---|---|
| macOS 11+ | Apple Silicon | `wfai-cli-darwin-arm64` | yes |
| macOS 11+ | Intel | `wfai-cli-darwin-amd64` | yes |
| Windows 10/11 | x64 | `wfai-cli-windows-amd64.exe` | yes (needs the WebView2 runtime, present on Windows 11) |
| Windows 10/11 | ARM64 | `wfai-cli-windows-arm64.exe` | yes (WebView2) |
| Linux (static) | x86_64 / ARM64 | `wfai-cli-linux-amd64` / `wfai-cli-linux-arm64` | no, export only |

Binaries are not code-signed. Files fetched with the installer are not quarantined; a browser-downloaded macOS binary may need `xattr -d com.apple.quarantine wfai-cli`.

## Requirements

Google Chrome, Chromium or Microsoft Edge, and a portal account with access to the tenant. Data stays on your machine; `exported/` contains customer telemetry, so keep it on approved storage and out of git.

## Uninstall

Delete the executable (`~/.local/bin/wfai-cli` or `%LOCALAPPDATA%\wfai-cli`) and, if you wish, the `.browser-profile` folder next to where you ran it (it keeps your portal login).
