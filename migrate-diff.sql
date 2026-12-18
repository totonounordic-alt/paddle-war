-- Vain vanhalle taululle, jossa diff-saraketta ei vielä ole. Tuotannossa tämä on jo ajettu (lokakuu 2026): ÄLÄ aja uudelleen.
ALTER TABLE scores ADD COLUMN diff TEXT NOT NULL DEFAULT 'normal';
CREATE INDEX IF NOT EXISTS idx_diff_score ON scores(diff, score DESC);
