#!/bin/bash
# Boo Quest player numbers, short lines for a phone. Counts are browsers (random ids), not people.
# Live:  cd web && sv run CLOUDFLARE_BOOS_QUEST_WORKER_DEPLOY_TOKEN -- ./stats.sh
# Local (wrangler dev database): ./stats.sh --local
set -euo pipefail
cd "$(dirname "$0")"
where=--remote; [ "${1:-}" = --local ] && where=--local
export CLOUDFLARE_API_TOKEN="${CLOUDFLARE_BOOS_QUEST_WORKER_DEPLOY_TOKEN:-}"
sql="SELECT count(*) AS visitors, sum(played) AS played,
  sum(played AND last_day >= date('now', '-6 days')) AS played7, sum(first_day = date('now')) AS new_today,
  sum(has_save) AS saves, sum(stage = 1) AS c1, sum(stage = 2) AS c1done, sum(stage = 3) AS c2done,
  (SELECT seconds FROM players WHERE has_save ORDER BY seconds LIMIT 1 OFFSET (SELECT count(*) / 2 FROM players WHERE has_save)) AS mid_seconds,
  (SELECT level FROM players WHERE has_save ORDER BY level LIMIT 1 OFFSET (SELECT count(*) / 2 FROM players WHERE has_save)) AS mid_level
  FROM players"
bunx wrangler@4.167.0 d1 execute boo-quest-players "$where" --json --command "$sql" | jq -r '.[0].results[0] |
  def n: . // 0;
  def hm: (. // 0) as $s | "\($s / 3600 | floor)h \($s % 3600 / 60 | floor)m";
  "Boo Quest players (browsers, not people)",
  "Pressed play: \(.played | n) (last 7 days: \(.played7 | n))",
  "Opened the page: \(.visitors | n) (new today: \(.new_today | n))",
  "Have a save: \(.saves | n)",
  "Chapter 1 in progress: \(.c1 | n)",
  "Chapter 1 done: \(.c1done | n)",
  "Chapter 2 done: \(.c2done | n)",
  "Typical play time: \(.mid_seconds | hm)",
  "Typical level: \(.mid_level | n)"'
