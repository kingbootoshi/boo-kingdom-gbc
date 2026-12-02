-- One row per random browser id. stage: 0 no save, 1 Chapter 1 in progress, 2 Chapter 1 done, 3 Chapter 2 done.
CREATE TABLE players (
  id TEXT PRIMARY KEY,
  first_day TEXT NOT NULL,
  last_day TEXT NOT NULL,
  played INTEGER NOT NULL,
  has_save INTEGER NOT NULL,
  stage INTEGER NOT NULL,
  level INTEGER NOT NULL,
  seconds INTEGER NOT NULL,
  boos INTEGER NOT NULL,
  areas INTEGER NOT NULL
);
