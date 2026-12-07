#!/usr/bin/env bash
# Install wfai-cli (pinned release, SHA-256 verified).
#   curl -fsSL https://raw.githubusercontent.com/mkol5222/wfai-cli/main/install.sh | bash
#   INSTALL_DIR=/usr/local/bin curl -fsSL https://raw.githubusercontent.com/mkol5222/wfai-cli/main/install.sh | bash
# The release this script installs is pinned below; override with WFAI_CLI_VERSION=vX.Y.Z.
set -euo pipefail

REPO="mkol5222/wfai-cli"
BIN="wfai-cli"
VERSION="${WFAI_CLI_VERSION:-v0.1.0}"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"
BASE_URL="https://github.com/${REPO}/releases/download/${VERSION}"

die() { echo "error: $*" >&2; exit 1; }
need_cmd() { command -v "$1" >/dev/null 2>&1 || die "required command not found: $1"; }
need_cmd curl; need_cmd uname

case "$(uname -s)" in
  Darwin) OS="darwin" ;;
  Linux)  OS="linux" ;;
  *)      die "unsupported OS: $(uname -s) (use install.ps1 on Windows)" ;;
esac
case "$(uname -m)" in
  x86_64|amd64)  ARCH="amd64" ;;
  arm64|aarch64) ARCH="arm64" ;;
  *)             die "unsupported architecture: $(uname -m)" ;;
esac
ASSET="${BIN}-${OS}-${ARCH}"

TMP="$(mktemp -d 2>/dev/null || mktemp -d -t "${BIN}-install")"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading ${ASSET} ${VERSION} from ${REPO}..."
curl -fsSL -o "${TMP}/${ASSET}" "${BASE_URL}/${ASSET}" || die "failed to download ${ASSET} (is ${VERSION} still published?)"
curl -fsSL -o "${TMP}/SHA256SUMS" "${BASE_URL}/SHA256SUMS" || die "failed to download SHA256SUMS"

EXPECTED="$(awk -v f="${ASSET}" '$2 == f || $2 == ("*" f) { print $1; exit }' "${TMP}/SHA256SUMS")"
[ -n "$EXPECTED" ] || die "${ASSET} not found in SHA256SUMS"
if command -v sha256sum >/dev/null 2>&1; then ACTUAL="$(sha256sum "${TMP}/${ASSET}" | awk '{ print $1 }')"
elif command -v shasum >/dev/null 2>&1; then ACTUAL="$(shasum -a 256 "${TMP}/${ASSET}" | awk '{ print $1 }')"
else die "neither sha256sum nor shasum is installed; cannot verify checksum"; fi
[ "$ACTUAL" = "$EXPECTED" ] || die "checksum mismatch for ${ASSET} (expected ${EXPECTED}, got ${ACTUAL})"
echo "Verified SHA-256: ${ACTUAL}"

mkdir -p "$INSTALL_DIR"
DEST="${INSTALL_DIR}/${BIN}"
cp "${TMP}/${ASSET}" "${DEST}.tmp"; chmod 0755 "${DEST}.tmp"; mv -f "${DEST}.tmp" "$DEST"
echo "Installed ${DEST}"
"$DEST" --version || true

case ":${PATH}:" in
  *":${INSTALL_DIR}:"*) ;;
  *) echo ""; echo "Note: ${INSTALL_DIR} is not in your PATH. Add it to your shell profile:"; echo "  export PATH=\"${INSTALL_DIR}:\$PATH\"" ;;
esac
