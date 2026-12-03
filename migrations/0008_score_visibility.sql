-- Score hiding is opt-in per leaderboard, enabled through reviewed registry migrations.
ALTER TABLE leaderboards ADD COLUMN allow_hiding INTEGER NOT NULL DEFAULT 0
  CONSTRAINT allow_hiding_valid CHECK (allow_hiding IN (0, 1));
--> statement-breakpoint
ALTER TABLE scores ADD COLUMN hidden INTEGER NOT NULL DEFAULT 0
  CONSTRAINT score_hidden_valid CHECK (hidden IN (0, 1));
