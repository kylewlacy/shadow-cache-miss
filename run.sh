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
BRIOCHE_DATA_DIR="$(cd data/alice && pwd)" brioche build -p demo -e fizz -o data/outputs/1-alice-fizz --replace
echo "-------------"
echo
echo "---- Bob ----"
BRIOCHE_DATA_DIR="$(cd data/bob && pwd)" brioche build -p demo -e buzz -o data/outputs/2-bob-buzz --replace --sync
echo "-------------"
echo
echo "--- Alice ---"
BRIOCHE_DATA_DIR="$(cd data/bob && pwd)" brioche build -p demo -e buzz -o data/outputs/3-alice-buzz --replace
echo "-------------"
