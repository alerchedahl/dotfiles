#!/usr/bin/env bash
set -euo pipefail

# Keep the release and checksum together when updating Nerd Fonts.
FONT_VERSION="3.5.1"
FONT_SHA256="239395baf60c89b2eaf4862b6b09db0ef95605cd3e8eef51c00345822a81a665"
FONT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/fonts/FiraCode"

for tool in curl unzip sha256sum fc-cache code; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "Missing required command: $tool. See README.md for prerequisites." >&2
        exit 1
    fi
done

download_dir="$(mktemp -d)"
trap 'rm -rf -- "$download_dir"' EXIT

curl --fail --location --show-error --retry 3 \
    "https://github.com/ryanoasis/nerd-fonts/releases/download/v${FONT_VERSION}/FiraCode.zip" \
    --output "$download_dir/FiraCode.zip"
printf '%s  %s\n' "$FONT_SHA256" "$download_dir/FiraCode.zip" | sha256sum --check -

# Install only the Mono family selected in the tracked VS Code settings.
unzip -q "$download_dir/FiraCode.zip" 'FiraCodeNerdFontMono-*.ttf' -d "$download_dir/fonts"
install -d "$FONT_DIR"
install -m644 "$download_dir"/fonts/FiraCodeNerdFontMono-*.ttf "$FONT_DIR/"
fc-cache -f "$FONT_DIR"

# This extension supplies the Arctis Moon theme. Existing installs are kept.
code --install-extension avidworks.arctis

echo "FiraCode Nerd Font Mono and Arctis installed. Restart VS Code to apply."
