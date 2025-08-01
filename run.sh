#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
cd "$script_dir"

# Delete and recreate data dir
mkdir -p data
chmod -R +w data
rm -rf data
mkdir -p data/alice data/bob data/cache data/outputs

# Use a local dir as a shared cache
BRIOCHE_CACHE_URL="file://$(cd data/cache && pwd)"
export BRIOCHE_CACHE_URL

# Alice: build `bar2` (includes `foo` and `empty2`)
echo "--- Alice ---"
BRIOCHE_DATA_DIR="$(cd data/alice && pwd)" brioche build -p demo -e bar2 -o data/outputs/1-alice-bar2
echo "-------------"
echo

# Bob: build and sync `baz` (includes `foo`, `bar`, `empty1`)
echo "---- Bob ----"
BRIOCHE_DATA_DIR="$(cd data/bob && pwd)" brioche build -p demo -e baz --sync -o data/outputs/2-bob-baz
echo "-------------"
echo

# Alice: build `baz` and `baz2`. `baz` is a remote cache hit and `baz2` is
# a remote cache miss
echo "--- Alice ---"
BRIOCHE_DATA_DIR="$(cd data/alice && pwd)" brioche build -p demo -e baz -o data/outputs/3-alice-baz
echo "-------------"
BRIOCHE_DATA_DIR="$(cd data/alice && pwd)" brioche build -p demo -e baz2 -o data/outputs/4-alice-baz2
echo "-------------"
echo

# Bob: build `baz2` for good measure. This only bakes `empty2`, then `baz2` is
# a local cache hit (re-using the result from `baz`)
echo "---- Bob ----"
BRIOCHE_DATA_DIR="$(cd data/bob && pwd)" brioche build -p demo -e baz2 --sync -o data/outputs/5-bob-baz2
echo "-------------"
