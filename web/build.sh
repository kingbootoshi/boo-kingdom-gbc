#!/bin/bash
# Builds web/dist for boos.quest: the page, its images, the pinned binjgb emulator and the released ROM.
# Deploy: cd web && sv run CLOUDFLARE_BOOS_QUEST_WORKER_DEPLOY_TOKEN -- ./deploy.sh
set -euo pipefail
cd "$(dirname "$0")"

BINJGB=https://raw.githubusercontent.com/binji/binjgb/16621111ed0ee73bcc45c912a823bcebedcffc0f
ROM_URL=https://github.com/kingbootoshi/boo-kingdom-gbc/releases/download/v2.0/boo-kingdom.gbc
ROM_SHA=3b90762b4c61d08832f543c63d3b4b60a4d96bc192cb35c8ec6ab975856d77a5

fetch() {  # url, out, sha256 ("-" skips the check, for the license text)
  curl -fsSL "$1" -o "$2"
  [ "$3" = - ] || echo "$3  $2" | sha256sum -c --quiet -
}

mkdir -p dist/emu
cp index.html _headers og.png icon.png dist/
cp -r art fonts dist/
fetch "$BINJGB/docs/binjgb.js" dist/emu/binjgb.js a68e5854b5d68339a34c0aa0b6dbeacd615ed316657ee17b63dafa5e00561b09
fetch "$BINJGB/docs/binjgb.wasm" dist/emu/binjgb.wasm 52c165069441a09180b4bd63464318aa7b861b1d36e0d05e8047b48619fd2f0b
fetch "$BINJGB/LICENSE" dist/emu/LICENSE -
fetch "$ROM_URL" dist/boo-quest.gbc "$ROM_SHA"
echo "web/dist ready"
