#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
cd "$script_dir"

# Delete and recreate data dir
mkdir -p data
chmod -R +w data
rm -rf data
mkdir -p data/alice data/bob data/cache data/outputs

BRIOCHE_CACHE_URL="file://$(cd data/cache && pwd)"
export BRIOCHE_CACHE_URL

echo "--- Alice ---"
BRIOCHE_DATA_DIR="$(cd data/alice && pwd)" brioche build -p demo -e bar2 -o data/outputs/1-alice-bar2
echo "-------------"
echo
echo "---- Bob ----"
BRIOCHE_DATA_DIR="$(cd data/bob && pwd)" brioche build -p demo -e baz --sync -o data/outputs/2-bob-baz
echo "-------------"
echo
echo "--- Alice ---"
BRIOCHE_DATA_DIR="$(cd data/alice && pwd)" brioche build -p demo -e baz -o data/outputs/3-alice-baz
echo "-------------"
BRIOCHE_DATA_DIR="$(cd data/alice && pwd)" brioche build -p demo -e baz2 -o data/outputs/4-alice-baz2
echo "-------------"
echo
echo "---- Bob ----"
BRIOCHE_DATA_DIR="$(cd data/bob && pwd)" brioche build -p demo -e baz2 --sync -o data/outputs/5-bob-baz2
echo "-------------"
