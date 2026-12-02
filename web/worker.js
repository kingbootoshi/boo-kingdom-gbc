// Runs only for /api/* (assets.run_worker_first); every other path is a static asset.
// One row per random browser id in D1; progress only ever moves forward.
const ID = /^[A-Za-z0-9_-]{22}$/;
const MAX_BODY = 512;
const int = (v, lo, hi) => Number.isInteger(v) && v >= lo && v <= hi;
const reply = status => new Response(null, { status, headers: { "Cache-Control": "no-store", "X-Content-Type-Options": "nosniff" } });

function parse(text) {
  let b;
  try { b = JSON.parse(text); } catch { return null; }
  if (!b || !ID.test(b.id) || !int(b.played, 0, 1)) return null;
  const s = b.save;
  if (s === null) return { id: b.id, played: b.played, save: null };
  if (!s || !int(s.stage, 1, 3) || !int(s.level, 1, 256) || !int(s.seconds, 0, 65535) || !int(s.boos, 0, 112) || !int(s.areas, 0, 64)) return null;
  return { id: b.id, played: b.played, save: s };
}

const UPSERT = `INSERT INTO players (id, first_day, last_day, played, has_save, stage, level, seconds, boos, areas, last_play_day)
  VALUES (?1, ?2, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10)
  ON CONFLICT (id) DO UPDATE SET last_day = excluded.last_day, last_play_day = coalesce(excluded.last_play_day, last_play_day),
    played = max(played, excluded.played), has_save = max(has_save, excluded.has_save),
    stage = max(stage, excluded.stage), level = max(level, excluded.level), seconds = max(seconds, excluded.seconds),
    boos = max(boos, excluded.boos), areas = max(areas, excluded.areas)`;

export default {
  async fetch(req, env) {
    if (new URL(req.url).pathname !== "/api/ping") return reply(404);
    if (req.method !== "POST") return reply(405);
    if (Number(req.headers.get("Content-Length") || 0) > MAX_BODY) return reply(413);
    const { success } = await env.PING_LIMIT.limit({ key: req.headers.get("CF-Connecting-IP") || "unknown" });
    if (!success) return reply(429);
    const text = await req.text();
    const p = text.length <= MAX_BODY ? parse(text) : null;
    if (!p) return reply(400);
    const s = p.save || { stage: 0, level: 0, seconds: 0, boos: 0, areas: 0 };
    const day = new Date().toISOString().slice(0, 10);
    try {
      await env.DB.prepare(UPSERT).bind(p.id, day, p.played, p.save ? 1 : 0, s.stage, s.level, s.seconds, s.boos, s.areas, p.played ? day : null).run();
    } catch {
      return reply(503);
    }
    return reply(204);
  },
};
