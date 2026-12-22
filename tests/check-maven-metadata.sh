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

for a in engine-api engine-kmp-iosarm64; do
  grep '<version>0.17.5-3</version>' "$out/tv/nomercy/$a/maven-metadata.xml" > /dev/null || { echo "FAIL $a lacks 0.17.5-3"; exit 1; }
done
grep '<release>0.17.5-10</release>' "$out/tv/nomercy/engine-api/maven-metadata.xml" > /dev/null || { echo "FAIL build 10 is not newer than build 3"; exit 1; }
echo "PASS libass release feeds the engine artifacts"
