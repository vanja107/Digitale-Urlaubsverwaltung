-- SQLite-Schema Digitale Urlaubsverwaltung
-- Grundlage: docs/erm-erweiterung.md (Personalstamm + Urlaubsprozess)
--
-- SQLite hat keine eigenen Datumstypen. Spalten mit DATE/DATETIME werden trotzdem
-- so deklariert und als ISO-8601-Text gespeichert:
--   DATE     -> JJJJ-MM-TT          (z. B. 2027-01-04)
--   DATETIME -> JJJJ-MM-TT HH:MM:SS (z. B. 2026-12-18 10:00:00)
-- Die CHECK-Bedingungen mit date()/datetime() erzwingen dieses Format.

PRAGMA foreign_keys = ON;

-- ============================================================
-- Personalstamm
-- ============================================================

CREATE TABLE IF NOT EXISTS rolle (
    rolle_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    bezeichnung TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS mitarbeiter (
    mitarbeiter_id INTEGER PRIMARY KEY AUTOINCREMENT,
    vorname        TEXT NOT NULL,
    nachname       TEXT NOT NULL,
    rolle_id       INTEGER NOT NULL,
    FOREIGN KEY (rolle_id) REFERENCES rolle (rolle_id)
);

CREATE TABLE IF NOT EXISTS abteilung (
    abteilung_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name         TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS zuordnung (
    mitarbeiter_id INTEGER NOT NULL,
    abteilung_id   INTEGER NOT NULL,
    gueltig_ab     DATE NOT NULL,
    gueltig_bis    DATE,
    PRIMARY KEY (mitarbeiter_id, abteilung_id, gueltig_ab),
    FOREIGN KEY (mitarbeiter_id) REFERENCES mitarbeiter (mitarbeiter_id),
    FOREIGN KEY (abteilung_id) REFERENCES abteilung (abteilung_id),
    CHECK (date(gueltig_ab) IS gueltig_ab),
    CHECK (gueltig_bis IS NULL OR (date(gueltig_bis) IS gueltig_bis
                                   AND gueltig_bis >= gueltig_ab))
);

CREATE TABLE IF NOT EXISTS zustaendigkeit (
    abteilung_id   INTEGER NOT NULL,
    mitarbeiter_id INTEGER NOT NULL,
    art            TEXT NOT NULL CHECK (art IN ('Leitung', 'Vertretung')),
    PRIMARY KEY (abteilung_id, mitarbeiter_id),
    FOREIGN KEY (abteilung_id) REFERENCES abteilung (abteilung_id),
    FOREIGN KEY (mitarbeiter_id) REFERENCES mitarbeiter (mitarbeiter_id)
);

-- ============================================================
-- Urlaubsprozess
-- ============================================================

CREATE TABLE IF NOT EXISTS status (
    status_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    bezeichnung TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS antrag (
    antrag_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    mitarbeiter_id INTEGER NOT NULL,
    status_id      INTEGER NOT NULL,
    beginn         DATE NOT NULL,
    ende           DATE NOT NULL,
    eingereicht_am DATETIME NOT NULL,
    FOREIGN KEY (mitarbeiter_id) REFERENCES mitarbeiter (mitarbeiter_id),
    FOREIGN KEY (status_id) REFERENCES status (status_id),
    CHECK (date(beginn) IS beginn),
    CHECK (date(ende) IS ende),
    CHECK (datetime(eingereicht_am) IS eingereicht_am),
    CHECK (ende >= beginn)
);

-- Eine Freigabe je beteiligter Abteilung und Antrag.
-- "Mindestens eine Freigabe je Antrag" lässt sich per Fremdschlüssel nicht erzwingen
-- und wird im Backend bzw. per Kontrollabfrage geprüft.
CREATE TABLE IF NOT EXISTS freigabe (
    freigabe_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    antrag_id      INTEGER NOT NULL,
    abteilung_id   INTEGER NOT NULL,
    mitarbeiter_id INTEGER NOT NULL,
    ergebnis       TEXT CHECK (ergebnis IN ('zugestimmt', 'abgelehnt')),
    begruendung    TEXT,
    entschieden_am DATETIME,
    UNIQUE (antrag_id, abteilung_id),
    FOREIGN KEY (antrag_id) REFERENCES antrag (antrag_id),
    FOREIGN KEY (abteilung_id) REFERENCES abteilung (abteilung_id),
    FOREIGN KEY (mitarbeiter_id) REFERENCES mitarbeiter (mitarbeiter_id),
    CHECK (entschieden_am IS NULL OR datetime(entschieden_am) IS entschieden_am),
    CHECK ((ergebnis IS NULL) = (entschieden_am IS NULL)),
    CHECK (ergebnis IS NULL OR ergebnis <> 'abgelehnt'
           OR (begruendung IS NOT NULL AND trim(begruendung) <> ''))
);

-- Wird über den Antrag identifiziert (höchstens eine Entscheidung je Antrag).
CREATE TABLE IF NOT EXISTS entscheidung (
    antrag_id      INTEGER PRIMARY KEY,
    mitarbeiter_id INTEGER NOT NULL,
    ergebnis       TEXT NOT NULL CHECK (ergebnis IN ('zugestimmt', 'abgelehnt')),
    begruendung    TEXT,
    entschieden_am DATETIME NOT NULL,
    FOREIGN KEY (antrag_id) REFERENCES antrag (antrag_id),
    FOREIGN KEY (mitarbeiter_id) REFERENCES mitarbeiter (mitarbeiter_id),
    CHECK (datetime(entschieden_am) IS entschieden_am),
    CHECK (ergebnis <> 'abgelehnt'
           OR (begruendung IS NOT NULL AND trim(begruendung) <> ''))
);

-- Wird über den Antrag identifiziert (höchstens eine Benachrichtigung je Antrag).
CREATE TABLE IF NOT EXISTS benachrichtigung (
    antrag_id   INTEGER PRIMARY KEY,
    erstellt_am DATETIME NOT NULL,
    gelesen_am  DATETIME,
    FOREIGN KEY (antrag_id) REFERENCES antrag (antrag_id),
    CHECK (datetime(erstellt_am) IS erstellt_am),
    CHECK (gelesen_am IS NULL OR datetime(gelesen_am) IS gelesen_am)
);

-- Wird über den Antrag identifiziert (höchstens eine Übergabe je Antrag).
-- mitarbeiter_id und uebernommen_am werden erst gesetzt, wenn die Verwaltung bestätigt.
CREATE TABLE IF NOT EXISTS uebergabe (
    antrag_id      INTEGER PRIMARY KEY,
    mitarbeiter_id INTEGER,
    uebergeben_am  DATETIME NOT NULL,
    uebernommen_am DATETIME,
    FOREIGN KEY (antrag_id) REFERENCES antrag (antrag_id),
    FOREIGN KEY (mitarbeiter_id) REFERENCES mitarbeiter (mitarbeiter_id),
    CHECK (datetime(uebergeben_am) IS uebergeben_am),
    CHECK (uebernommen_am IS NULL OR datetime(uebernommen_am) IS uebernommen_am),
    CHECK ((mitarbeiter_id IS NULL) = (uebernommen_am IS NULL))
);

-- ============================================================
-- Indizes für Fremdschlüssel
-- ============================================================

CREATE INDEX IF NOT EXISTS idx_mitarbeiter_rolle ON mitarbeiter (rolle_id);
CREATE INDEX IF NOT EXISTS idx_zuordnung_abteilung ON zuordnung (abteilung_id);
CREATE INDEX IF NOT EXISTS idx_zustaendigkeit_mitarbeiter ON zustaendigkeit (mitarbeiter_id);
CREATE INDEX IF NOT EXISTS idx_antrag_mitarbeiter ON antrag (mitarbeiter_id);
CREATE INDEX IF NOT EXISTS idx_antrag_status ON antrag (status_id);
CREATE INDEX IF NOT EXISTS idx_freigabe_abteilung ON freigabe (abteilung_id);
CREATE INDEX IF NOT EXISTS idx_freigabe_mitarbeiter ON freigabe (mitarbeiter_id);
CREATE INDEX IF NOT EXISTS idx_entscheidung_mitarbeiter ON entscheidung (mitarbeiter_id);
CREATE INDEX IF NOT EXISTS idx_uebergabe_mitarbeiter ON uebergabe (mitarbeiter_id);
