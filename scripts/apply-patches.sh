#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DESTINATION="${1:-$ROOT/build/crispy-doom-ds-plus}"
COMMIT="84fa41b790488b7e0e2e8a5f56c4c462fbaddada"
UPSTREAM_CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/doomdsplus-upstream"

if [ -e "$DESTINATION" ]; then
    echo "ERROR: destination already exists: $DESTINATION" >&2
    exit 1
fi

mkdir -p "$(dirname "$DESTINATION")"

if [ -n "${CRISPY_DOOM_ARCHIVE:-}" ]; then
    mkdir -p "$DESTINATION"
    tar -xzf "$CRISPY_DOOM_ARCHIVE" --strip-components=1 -C "$DESTINATION"
else
    if [ ! -d "$UPSTREAM_CACHE/.git" ]; then
        git clone --filter=blob:none --no-checkout \
            https://github.com/fabiangreffrath/crispy-doom.git \
            "$UPSTREAM_CACHE"
    fi
    git -C "$UPSTREAM_CACHE" fetch --depth 1 origin "$COMMIT"
    mkdir -p "$DESTINATION"
    git -C "$UPSTREAM_CACHE" archive "$COMMIT" | tar -x -C "$DESTINATION"
fi

for patch_name in \
    stage3-rgds-input.patch \
    stage4-dual-output.patch \
    stage5-permanent-automap.patch \
    stage6-hires-hud-controls.patch \
    stage7-final-integration.patch \
    stage8-touch-controls-hudfix.patch \
    stage9-touch-input-fallback.patch \
    stage10-direct-touch-weapon.patch
do
    patch -d "$DESTINATION" -p1 < "$ROOT/patches/$patch_name"
done

for patch_name in \
    stage11-system-hotkeys-screenshots.patch \
    stage12-console-menu-cleanup.patch \
    stage13-start-select-debounce.patch \
    stage14-controls-combined-screenshot.patch \
    stage15-compact-controls.patch \
    stage16-menu-touch-style.patch
do
    git -C "$DESTINATION" apply --recount "$ROOT/patches/$patch_name"
done

if [ ! -x "$DESTINATION/configure" ]; then
    (cd "$DESTINATION" && autoreconf -fiv)
fi

echo "Doom DS Plus 1.0.0 source prepared in: $DESTINATION"
