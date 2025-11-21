#!/bin/sh
set -e

# If Packages aren't installed, install them.
if [[ ! -d "Packages" || ! -d "ServerPackages" ]]; then
    sh scripts/install_packages.sh
fi

rojo sourcemap default.project.json -o sourcemap.json

ROBLOX_DEV=false darklua process --config .darklua.json src/ dist/
blink src/Network/init.blink
rojo build build.project.json -o dist/Build.rbxl
