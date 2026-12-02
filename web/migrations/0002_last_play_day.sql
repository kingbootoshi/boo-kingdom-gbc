-- The last day this browser pressed play; last_day moves on every visit, so it can't answer "played recently".
ALTER TABLE players ADD COLUMN last_play_day TEXT;
