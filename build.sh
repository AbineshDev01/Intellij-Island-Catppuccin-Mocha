#!/usr/bin/env bash
# Builds dist/Intellij-Island-Catppuccin-Mocha.zip, installable via
# Settings > Plugins > gear icon > Install Plugin from Disk...
set -euo pipefail
cd "$(dirname "$0")"
NAME=Intellij-Island-Catppuccin-Mocha
rm -rf build dist
mkdir -p build/$NAME/lib dist
(cd src/main/resources && zip -q -r -X ../../../build/$NAME/lib/catppuccin-mocha-islands.jar META-INF themes)
(cd build && zip -q -r -X ../dist/$NAME.zip $NAME)
echo "Built dist/$NAME.zip"
