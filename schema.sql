-- Uusi asennus (tyhjä tietokanta). Vastaa tuotannon taulua 18.12.2026.
CREATE TABLE IF NOT EXISTS scores(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, score INTEGER NOT NULL, ts INTEGER NOT NULL, iph TEXT, tok TEXT UNIQUE, diff TEXT NOT NULL DEFAULT 'normal');
CREATE INDEX IF NOT EXISTS idx_diff_score ON scores(diff, score DESC);
