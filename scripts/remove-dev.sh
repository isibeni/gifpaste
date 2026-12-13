#!/bin/bash
# Removes "GifPaste Dev" completely: quits it and deletes the app, its settings,
# its API key and its Accessibility permission. Never touches the regular / Homebrew GifPaste.
# Rebuild afterwards with: scripts/build.sh dev
set -euo pipefail
cd "$(dirname "$0")/.."   # repo root

BUNDLE_ID="io.github.isibeni.gifpaste.dev"

pkill -x GifPasteDev || true
# tccutil can only resolve the bundle ID while the app exists, so reset before deleting it.
tccutil reset Accessibility "$BUNDLE_ID" >/dev/null 2>&1 || true
rm -rf "/Applications/GifPaste Dev.app" "GifPaste Dev.app"
defaults delete "$BUNDLE_ID" 2>/dev/null || true
security delete-generic-password -s "GifPaste Dev" -a giphy-api-key >/dev/null 2>&1 || true
echo "✓ GifPaste Dev removed (app, settings, API key, Accessibility)"
echo "  If 'Launch at Login' was on, remove the stale entry in System Settings → General → Login Items."
