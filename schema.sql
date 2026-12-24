CREATE TABLE IF NOT EXISTS members (
 id TEXT PRIMARY KEY, code TEXT NOT NULL UNIQUE, date TEXT NOT NULL,
 nom TEXT NOT NULL, prenom TEXT NOT NULL, naissance TEXT, lieu TEXT, type TEXT, identite TEXT, sexe TEXT, adresse TEXT, departement TEXT, commune TEXT, telephone TEXT NOT NULL, whatsapp TEXT, email TEXT, profession TEXT, kalite_manm TEXT NOT NULL, wol_manm TEXT NOT NULL,
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_members_nom ON members(nom, prenom);
CREATE INDEX IF NOT EXISTS idx_members_telephone ON members(telephone);
