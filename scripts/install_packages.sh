#!/bin/sh
set -e
wally install

rojo sourcemap default.project.json -o sourcemap.json

if [ -d "Packages" ]; then
	wally-package-types --sourcemap sourcemap.json Packages/
elif [ -d "ServerPackages" ]; then
	wally-package-types --sourcemap sourcemap.json ServerPackages/
fi
