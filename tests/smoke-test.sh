#!/bin/sh

set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)

test -s "$ROOT/README.md"
test -s "$ROOT/LICENSE"
test -s "$ROOT/extensions/kindle-surf/menu.json"
test -x "$ROOT/extensions/kindle-surf/kindle-surf.sh" || chmod +x "$ROOT/extensions/kindle-surf/kindle-surf.sh"

grep -q 'Open Web & YouTube' "$ROOT/extensions/kindle-surf/menu.json"
grep -q 'GNU GENERAL PUBLIC LICENSE' "$ROOT/LICENSE"
grep -q 'lipc-set-prop' "$ROOT/extensions/kindle-surf/kindle-surf.sh"

echo 'Kindle Surf smoke test passed.'

