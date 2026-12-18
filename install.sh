#!/bin/sh
# Install a public release without overwriting an existing notebook app.
set -eu
umask 077
repo=sujitsilas/aithrel-notebook
tag=v0.1.3-beta.1
archive=Aithrel-Notebook-0.1.3-arm64.zip
expected=b82720cdd66a202258e1e64e2b46a688e714ebb39224abb468815e0ad7eac986
fail() { printf '%s\n' "$1" >&2; exit 1; }

[ "$(uname -s)" = Darwin ] && [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" = 1 ] ||
    fail 'This test build requires an Apple Silicon Mac.'
major=$(sw_vers -productVersion | cut -d. -f1)
[ "$major" -ge 14 ] || fail 'This test build requires macOS 14 or later.'
target="$HOME/Applications/Aithrel Notebook.app"
if [ -e "$target" ] || [ -L "$target" ]; then
    fail 'Aithrel Notebook is already installed. See the README for update instructions.'
fi
mkdir -p "$HOME/Applications"
work=$(mktemp -d "$HOME/Applications/.aithrel-install.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
if [ "$#" -eq 1 ]; then
    cp "$1" "$work/$archive"
elif [ "$#" -eq 0 ]; then
    curl --fail --show-error --location --proto '=https' --output "$work/$archive" \
        "https://github.com/$repo/releases/download/$tag/$archive"
else
    fail 'Usage: ./install.sh [path-to-release.zip]'
fi
cd "$work"
printf '%s  %s\n' "$expected" "$archive" | shasum -a 256 -c - || fail 'Download checksum mismatch. Installation stopped.'
ditto -x -k "$archive" .
app="$work/Aithrel Notebook.app"
codesign --verify --deep --strict "$app"
[ "$(plutil -extract CFBundleIdentifier raw "$app/Contents/Info.plist")" = local.aithrel.notebook ] ||
    fail 'Unexpected app identifier.'
mv -n "$app" "$target"
[ ! -e "$app" ] || fail 'Aithrel already exists. No replacement was made.'
printf 'Installed %s\n' "$target"
