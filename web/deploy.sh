#!/bin/bash
# Run through sv so the token never leaves its env: sv run CLOUDFLARE_BOOS_QUEST_WORKER_DEPLOY_TOKEN -- ./deploy.sh
set -euo pipefail
cd "$(dirname "$0")"
./build.sh
CLOUDFLARE_API_TOKEN="$CLOUDFLARE_BOOS_QUEST_WORKER_DEPLOY_TOKEN" bunx wrangler@4.167.0 deploy
