#!/usr/bin/env bash

set -euo pipefail

EXPECTED="PROJECT BUBBLE CORE INITIALIZED"
ACTUAL="$(./build/bubble-core)"

if [[ "$ACTUAL" == "$EXPECTED" ]]; then
    echo "PASS: Bubble Core initialized successfully"
else
    echo "FAIL: Unexpected output"
    exit 1
fi
