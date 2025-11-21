#!/bin/sh
set -e

if [[ ! -d "Packages" || ! -d "ServerPackages" ]]; then
    sh scripts/install_packages.sh
fi

rojo serve build.project.json \
    & rojo sourcemap default.project.json -o sourcemap.json --watch \
	& blink src/Network/init.blink --watch \
    & ROBLOX_DEV=true darklua process --config .darklua.json --watch src/ dist/
