#!/usr/bin/env bash
# Збірка і тести для Linux / macOS
set -euo pipefail
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
./build/hello
