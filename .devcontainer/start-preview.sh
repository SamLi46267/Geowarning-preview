#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
git pull --ff-only origin main || printf '%s\n' "Preview refresh failed. Serving the current checkout."
nohup python3 -m http.server 8000 --bind 0.0.0.0 --directory site >/tmp/geowarning-preview.log 2>&1 </dev/null &
