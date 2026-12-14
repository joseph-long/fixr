#!/usr/bin/env bash
# Build libxrif from the xrif submodule into src/fixr/. The ctypes bindings to it are
# committed as src/fixr/_xrif.py (see generate_bindings.sh).
set -euxo pipefail
cd "$(dirname "$0")"
# initialize the submodule if needed, without resetting a checkout being updated
[[ -e xrif/CMakeLists.txt ]] || git submodule update --init --recursive

if [[ $(uname) == "Darwin" ]]; then
    extraDefines=(-DCMAKE_C_FLAGS=-DXRIF_NO_OMP -DCMAKE_OSX_SYSROOT=/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk)
    libExtension=dylib
else
    extraDefines=()
    libExtension=so
fi

cmake -S xrif -B xrif/build "${extraDefines[@]}"
cmake --build xrif/build -j "$(getconf _NPROCESSORS_ONLN)"
cp "xrif/build/src/libxrif.$libExtension" src/fixr/
