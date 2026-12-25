#!/bin/sh
# Grinder : compilation locale macOS (binaire universel) -> dist/Grinder.vst3 ; "install" copie dans ~/Library/Audio/Plug-Ins/VST3
set -e
cd "$(dirname "$0")"
cmake -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64"
cmake --build build --config Release --parallel 4
rm -rf dist && mkdir -p dist
cp -R build/Grinder_artefacts/Release/VST3/Grinder.vst3 dist/ 2>/dev/null || cp -R build/Grinder_artefacts/VST3/Grinder.vst3 dist/
codesign --force --deep --sign - dist/Grinder.vst3 || true
echo "Termine : dist/Grinder.vst3"
if [ "$1" = "install" ]; then mkdir -p ~/Library/Audio/Plug-Ins/VST3 && cp -R dist/Grinder.vst3 ~/Library/Audio/Plug-Ins/VST3/ && echo "Installe."; fi
