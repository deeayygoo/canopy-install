#!/usr/bin/env bash
# Canopy by OLIVE — public prebuilt installer for macOS (Apple Silicon & Intel) and Linux.
#
# One-line install:
#   curl -fsSL https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.sh | bash
#
# Options:
#   --prefix <dir>     Install prefix on Linux (default: ~/.local) or app dir on macOS (/Applications)
#   --uninstall        Remove installed Canopy binaries/shortcuts (preserves your ~/.olive profile)
#   --dry-run          Print planned steps without modifying the system
#   -h, --help         Show this help message

set -euo pipefail

RELEASE_BASE="${CANOPY_RELEASE_BASE:-https://github.com/deeayygoo/canopy-install/releases/latest/download}"
INSTALL_PREFIX="${CANOPY_PREFIX:-}"
UNINSTALL=0
DRY_RUN=0

say()  { printf "\033[1;32m==>\033[0m %s\n" "$*"; }
warn() { printf "\033[1;33m[warn]\033[0m %s\n" "$*" >&2; }
die()  { printf "\033[1;31m[error]\033[0m %s\n" "$*" >&2; exit 1; }

usage() {
  cat <<'EOF'
Canopy by OLIVE — public prebuilt installer (macOS & Linux)
Usage: install.sh [--prefix <dir>] [--uninstall] [--dry-run] [--help]
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --prefix)    INSTALL_PREFIX="${2:?--prefix requires a value}"; shift 2 ;;
    --uninstall) UNINSTALL=1; shift ;;
    --dry-run)   DRY_RUN=1; shift ;;
    -h|--help)   usage; exit 0 ;;
    *)           die "Unknown option: $1 (use --help)" ;;
  esac
done

OS="$(uname -s)"
ARCH="$(uname -m)"
case "$OS" in
  Darwin) PLATFORM="macos" ;;
  Linux)  PLATFORM="linux" ;;
  *)      die "Unsupported OS '$OS'. On Windows, run install.ps1 in PowerShell." ;;
esac

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf "[dry-run] %s\n" "$*"
  else
    "$@"
  fi
}

if [[ "$PLATFORM" == "macos" ]]; then
  if [[ -n "$INSTALL_PREFIX" ]]; then
    MAC_APP_DIR="$INSTALL_PREFIX"
  elif [[ -w "/Applications" ]]; then
    MAC_APP_DIR="/Applications"
  else
    MAC_APP_DIR="$HOME/Applications"
  fi
  MAC_APP="$MAC_APP_DIR/Canopy.app"
  CLI_BIN_DIR="$HOME/.local/bin"
else
  LINUX_PREFIX="${INSTALL_PREFIX:-$HOME/.local}"
  CLI_BIN_DIR="$LINUX_PREFIX/bin"
  LINUX_APPS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
  LINUX_ICONS_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor"
fi

if [[ "$UNINSTALL" -eq 1 ]]; then
  say "Uninstalling Canopy ($PLATFORM) — your profile data is never deleted."
  if [[ "$PLATFORM" == "macos" ]]; then
    run rm -rf "$MAC_APP" "$CLI_BIN_DIR/canopy"
    if [[ "$MAC_APP" != "$HOME/Applications/Canopy.app" ]]; then
      run rm -rf "$HOME/Applications/Canopy.app"
    fi
  else
    run rm -f "$CLI_BIN_DIR/canopy" "$CLI_BIN_DIR/canopy-core" "$LINUX_APPS_DIR/olive-canopy.desktop"
    for sz in 16 24 32 48 64 128 256 512; do
      run rm -f "$LINUX_ICONS_DIR/${sz}x${sz}/apps/olive-canopy.png"
    done
  fi
  say "Canopy uninstalled. Your chats and data in ~/.olive were left untouched."
  exit 0
fi

ASSET=""
if [[ "$PLATFORM" == "macos" ]]; then
  case "$ARCH" in
    arm64|aarch64) ASSET="Canopy-macos-arm64.tar.gz" ;;
    x86_64)        ASSET="Canopy-macos-x64.tar.gz" ;;
    *)             die "Unsupported macOS architecture: $ARCH" ;;
  esac
else
  case "$ARCH" in
    x86_64|amd64)  ASSET="Canopy-linux-x86_64.tar.gz" ;;
    arm64|aarch64) ASSET="Canopy-linux-arm64.tar.gz" ;;
    *)             die "Unsupported Linux architecture: $ARCH" ;;
  esac
fi

URL="${RELEASE_BASE}/${ASSET}"
SUMS_URL="${RELEASE_BASE}/SHA256SUMS.txt"

say "Installing Canopy by OLIVE on $PLATFORM ($ARCH)..."
if [[ "$DRY_RUN" -eq 1 ]]; then
  printf "[dry-run] Download %s\n" "$URL"
  printf "[dry-run] Verify SHA-256 against %s\n" "$SUMS_URL"
  exit 0
fi

command -v curl >/dev/null 2>&1 || die "curl is required to download Canopy."
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

say "Downloading $ASSET..."
curl -fL --progress-bar "$URL" -o "$TMP/$ASSET" \
  || die "Could not download $URL. Check https://github.com/deeayygoo/canopy-install/releases/latest for available platforms."

if curl -fsSL "$SUMS_URL" -o "$TMP/SHA256SUMS.txt" 2>/dev/null; then
  EXPECTED="$(awk -v f="$ASSET" '$2 == f || $2 == ("*" f) { print $1; exit }' "$TMP/SHA256SUMS.txt")"
  if [[ -n "$EXPECTED" ]]; then
    if command -v shasum >/dev/null 2>&1; then
      ACTUAL="$(shasum -a 256 "$TMP/$ASSET" | awk '{print $1}')"
    elif command -v sha256sum >/dev/null 2>&1; then
      ACTUAL="$(sha256sum "$TMP/$ASSET" | awk '{print $1}')"
    else
      ACTUAL=""
    fi
    if [[ -n "$ACTUAL" && "$ACTUAL" != "$EXPECTED" ]]; then
      die "SHA-256 checksum mismatch for $ASSET (expected $EXPECTED, got $ACTUAL)."
    fi
    [[ -n "$ACTUAL" ]] && say "SHA-256 checksum verified."
  fi
fi

if [[ "$PLATFORM" == "macos" ]]; then
  mkdir -p "$MAC_APP_DIR" "$CLI_BIN_DIR"
  tar -C "$TMP" -xzf "$TMP/$ASSET"
  rm -rf "$MAC_APP"
  cp -R "$TMP/Canopy.app" "$MAC_APP"
  xattr -dr com.apple.quarantine "$MAC_APP" 2>/dev/null || true
  cat > "$CLI_BIN_DIR/canopy" <<EOF
#!/usr/bin/env bash
exec "$MAC_APP/Contents/MacOS/canopy-app" "\$@"
EOF
  chmod +x "$CLI_BIN_DIR/canopy"
  say "Installed Canopy to $MAC_APP and CLI launcher to $CLI_BIN_DIR/canopy."
  say "Open Canopy from Applications or run 'canopy'."
else
  mkdir -p "$CLI_BIN_DIR" "$LINUX_APPS_DIR"
  tar -C "$TMP" -xzf "$TMP/$ASSET"
  install -Dm755 "$TMP/canopy/bin/canopy" "$CLI_BIN_DIR/canopy"
  install -Dm755 "$TMP/canopy/bin/canopy-core" "$CLI_BIN_DIR/canopy-core"
  if [[ -d "$TMP/canopy/icons/hicolor" ]]; then
    mkdir -p "$LINUX_ICONS_DIR"
    cp -R "$TMP/canopy/icons/hicolor/"* "$LINUX_ICONS_DIR/" 2>/dev/null || true
  fi
  cat > "$LINUX_APPS_DIR/olive-canopy.desktop" <<EOF
[Desktop Entry]
Name=Canopy
Comment=Local-first native AI workspace by OLIVE
Exec=$CLI_BIN_DIR/canopy
Icon=olive-canopy
Terminal=false
Type=Application
Categories=Development;Utility;
EOF
  say "Installed Canopy to $CLI_BIN_DIR/canopy."
fi
