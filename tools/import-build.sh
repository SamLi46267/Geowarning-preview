#!/usr/bin/env bash
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
source_repo=$(git -C "${1:?Pass the GeoWarning source checkout}" rev-parse --show-toplevel)
revision=$(git -C "$source_repo" rev-parse "${2:-HEAD}^{commit}")
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
git -C "$source_repo" archive "$revision" index.html favicon.svg manifest.webmanifest sw.js css js assets public-data |
  tar -x -C "$stage"
python3 - "$stage/js/config.js" <<'PY'
import re, sys
from pathlib import Path
p = Path(sys.argv[1])
text, count = re.subn(r"""(cloudflareWebAnalyticsToken:\s*)['"][^'"]*['"]""", r"\1''", p.read_text())
if count != 1:
    raise SystemExit("Expected one analytics configuration entry")
p.write_text(text)
PY
printf 'User-agent: *\nDisallow: /\n' > "$stage/robots.txt"
ALLOW_STALE_DATA=1 node "$source_repo/backend/prepare-site.mjs" "$stage"
python3 - "$stage" "$repo/site" <<'PY'
from pathlib import Path
from shutil import copytree, rmtree
import sys

source, target = map(Path, sys.argv[1:])
if target.name != "site" or target.is_symlink():
    raise SystemExit("Expected the preview site's local directory")
if target.exists():
    backup = target.with_name(".previous-site")
    if backup.exists():
        raise SystemExit("A previous import needs review")
    target.rename(backup)
    try:
        copytree(source, target)
    except BaseException:
        if target.exists():
            rmtree(target)
        backup.rename(target)
        raise
    rmtree(backup)
else:
    copytree(source, target)
PY
printf '%s\n' "$revision" > "$repo/SOURCE_COMMIT"
