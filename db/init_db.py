"""Erstellt die SQLite-Datenbank aus db/schema.sql.

Aufruf:
    python db/init_db.py
"""

from pathlib import Path
import sqlite3

DB_DIR = Path(__file__).resolve().parent
SCHEMA_PATH = DB_DIR / "schema.sql"
DB_PATH = DB_DIR / "urlaubsverwaltung.db"


def init_db(db_path: Path = DB_PATH) -> None:
    schema = SCHEMA_PATH.read_text(encoding="utf-8")
    conn = sqlite3.connect(db_path)
    try:
        conn.execute("PRAGMA foreign_keys = ON")
        conn.executescript(schema)
    finally:
        conn.close()
    print(f"Datenbank erstellt: {db_path}")


if __name__ == "__main__":
    init_db()
