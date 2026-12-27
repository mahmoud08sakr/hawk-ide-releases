#!/usr/bin/env bash
set -euo pipefail

REPO="mahmoud08sakr/hawk-ide-releases"
API_URL="https://api.github.com/repos/${REPO}/releases/latest"

echo "🦅 Hawk IDE Installer"
echo "====================="

OS="$(uname -s)"
ARCH="$(uname -m)"

fetch_release_json() {
  curl -fsSL -H "Accept: application/vnd.github+json" -H "User-Agent: HawkIDE-Installer" "$API_URL"
}

find_asset_url() {
  local json="$1"
  local pattern="$2"
  printf '%s' "$json" \
    | grep -oE '"browser_download_url":[[:space:]]*"[^"]+"' \
    | sed -E 's/^"browser_download_url":[[:space:]]*"([^"]+)"$/\1/' \
    | grep -iE "$pattern" \
    | head -n 1
}

RELEASE_JSON="$(fetch_release_json)"

if [[ "$OS" == "Darwin" ]]; then
  if [[ "$ARCH" == "arm64" ]]; then
    echo "Detected macOS (Apple Silicon / $ARCH)..."
    DMG_URL="$(find_asset_url "$RELEASE_JSON" '(aarch64|arm64)\.dmg$')"
  else
    echo "Detected macOS (Intel / $ARCH)..."
    DMG_URL="$(find_asset_url "$RELEASE_JSON" '(x64|x86_64)\.dmg$')"
  fi

  if [[ -z "$DMG_URL" ]]; then
    echo "Error: Could not find macOS .dmg installer in latest release."
    exit 1
  fi

  TMP_DIR="$(mktemp -d)"
  DMG_FILE="$TMP_DIR/Hawk-IDE.dmg"
  MOUNT_DIR="$TMP_DIR/mount"
  mkdir -p "$MOUNT_DIR"

  cleanup() {
    hdiutil detach "$MOUNT_DIR" -quiet >/dev/null 2>&1 || true
    rm -rf "$TMP_DIR"
  }
  trap cleanup EXIT

  echo "Downloading Hawk IDE..."
  curl -fL --progress-bar "$DMG_URL" -o "$DMG_FILE"

  echo "Mounting disk image..."
  hdiutil attach "$DMG_FILE" -mountpoint "$MOUNT_DIR" -nobrowse -quiet

  APP_SRC="$(find "$MOUNT_DIR" -maxdepth 2 -name '*.app' -print -quit)"
  if [[ -z "$APP_SRC" ]]; then
    echo "Error: Hawk IDE.app not found inside DMG."
    exit 1
  fi

  TARGET_APPS="/Applications"
  if [[ ! -w "$TARGET_APPS" ]]; then
    TARGET_APPS="$HOME/Applications"
    mkdir -p "$TARGET_APPS"
  fi

  APP_NAME="$(basename "$APP_SRC")"
  APP_DEST="$TARGET_APPS/$APP_NAME"

  echo "Installing to $APP_DEST..."
  rm -rf "$APP_DEST"
  cp -R "$APP_SRC" "$APP_DEST"

  # Clear any quarantine attribute so macOS opens Hawk IDE directly
  xattr -cr "$APP_DEST" >/dev/null 2>&1 || true

  echo ""
  echo "✅ Hawk IDE installed successfully to: $APP_DEST"
  echo "Launching Hawk IDE..."
  open "$APP_DEST"

elif [[ "$OS" == "Linux" ]]; then
  echo "Detected Linux ($ARCH)..."
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT

  if command -v apt >/dev/null 2>&1 && command -v dpkg >/dev/null 2>&1; then
    DEB_URL="$(find_asset_url "$RELEASE_JSON" '\.deb$')"
    if [[ -n "$DEB_URL" ]]; then
      DEB_FILE="$TMP_DIR/hawk-ide.deb"
      echo "Downloading Debian/Ubuntu package..."
      curl -fL --progress-bar "$DEB_URL" -o "$DEB_FILE"
      echo "Installing Hawk IDE (.deb)..."
      sudo apt install -y "$DEB_FILE"
      echo ""
      echo "✅ Hawk IDE installed! Launch it from your Applications menu or run: hawk-ide"
      exit 0
    fi
  fi

  APP_URL="$(find_asset_url "$RELEASE_JSON" '\.AppImage$')"
  if [[ -z "$APP_URL" ]]; then
    echo "Error: Could not find Linux installer in latest release."
    exit 1
  fi

  BIN_DIR="$HOME/.local/bin"
  mkdir -p "$BIN_DIR"
  APP_FILE="$BIN_DIR/hawk-ide.AppImage"
  echo "Downloading Hawk IDE AppImage..."
  curl -fL --progress-bar "$APP_URL" -o "$APP_FILE"
  chmod +x "$APP_FILE"
  echo ""
  echo "✅ Hawk IDE installed to: $APP_FILE"
  echo "Run it with: $APP_FILE"

else
  echo "Unsupported OS for install.sh ($OS)."
  echo "Download Windows installer at: https://mahmoud08sakr.github.io/hawk-ide-releases/"
  exit 1
fi
