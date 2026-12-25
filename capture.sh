#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact public preview URL.}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR to the evidence directory.}"
: "${RUNTIME_DIR:?RUNTIME_DIR must point to the OMGithub runtime scripts.}"
[[ "$CAPTURE_URL" == http://* || "$CAPTURE_URL" == https://* ]] || { echo 'CAPTURE_URL must be an absolute HTTP(S) URL.' >&2; exit 1; }
/usr/bin/time -p mkdir -p "$CAPTURE_DIR"
cd "$PROJECT_DIR"
# default-capture opens the exact URL in Chromium, waits for load/render readiness,
# captures desktop and mobile PNGs, closes its browser in a finally block, and maps
# temporary browser/navigation infrastructure errors to exit 75.
/usr/bin/time -p node "$RUNTIME_DIR/scripts/default-capture.mjs"
