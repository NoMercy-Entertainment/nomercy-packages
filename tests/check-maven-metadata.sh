#!/usr/bin/env bash
# Fixture test: a release of the folded monorepo feeds core and video metadata.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
out="$(mktemp -d)"
python3 "$here/../.github/scripts/build-maven-metadata.py" --fixture-dir "$here/maven-metadata-fixture" --output "$out"
for a in nomercy-player-core-kmp nomercy-video-player-compose; do
  grep -q '<version>9.9.9</version>' "$out/tv/nomercy/$a/maven-metadata.xml" || { echo "FAIL $a lacks 9.9.9"; exit 1; }
done
echo "PASS monorepo release feeds core and video"
