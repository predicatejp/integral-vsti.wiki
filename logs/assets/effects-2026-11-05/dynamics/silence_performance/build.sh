#!/bin/sh
set -eu
cd "$(dirname "$0")"
rustc --edition=2024 -D warnings -C opt-level=3 -C panic=abort -C codegen-units=16 main.rs -o effects
