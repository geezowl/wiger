#!/bin/bash
# Installs (or updates) the latest Wiger release into /Applications and opens it.
#   curl -fsSL https://raw.githubusercontent.com/geezowl/wiger/main/install.sh | bash
# Wiger is not notarized. Files downloaded with curl are not quarantined, so macOS opens the
# app without the "Apple could not verify" prompt that a browser download triggers.
set -euo pipefail

REPO="geezowl/wiger"
APPDIR="${APPDIR:-/Applications}"

[ "$(uname -s)" = Darwin ] || { echo "Wiger runs on macOS only." >&2; exit 1; }
MAJOR="$(sw_vers -productVersion | cut -d. -f1)"
[ "$MAJOR" -ge 14 ] || { echo "Wiger needs macOS 14 (Sonoma) or later." >&2; exit 1; }

TAG="$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/$REPO/releases/latest")"
TAG="${TAG##*/}"
VERSION="${TAG#v}"
[[ "$VERSION" =~ ^[0-9]+(\.[0-9]+)*$ ]] || { echo "Could not find the latest Wiger release." >&2; exit 1; }

TMP="$(mktemp -d)"
trap 'hdiutil detach -quiet "$TMP/mnt" 2>/dev/null || true; rm -rf "$TMP"' EXIT

echo "Downloading Wiger $VERSION..."
curl -fL --progress-bar -o "$TMP/Wiger.dmg" "https://github.com/$REPO/releases/download/$TAG/Wiger-$VERSION.dmg"
hdiutil attach -quiet -nobrowse -readonly -mountpoint "$TMP/mnt" "$TMP/Wiger.dmg"

# Quit a running copy only when replacing the one in /Applications.
if [ "$APPDIR" = /Applications ] && pgrep -xq Wiger; then
  echo "Quitting the running Wiger..."
  osascript -e 'quit app id "com.geezowl.wiger"' >/dev/null 2>&1 || pkill -x Wiger || true
  sleep 1
fi

echo "Installing into $APPDIR..."
rm -rf "$APPDIR/Wiger.app"
cp -R "$TMP/mnt/Wiger.app" "$APPDIR/"
xattr -dr com.apple.quarantine "$APPDIR/Wiger.app" 2>/dev/null || true

[ -n "${NO_OPEN:-}" ] || open "$APPDIR/Wiger.app"
echo "Wiger $VERSION is installed. Look for its icon in the menu bar."
