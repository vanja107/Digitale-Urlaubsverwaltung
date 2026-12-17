# Relationenmodell Personalstamm (E2-3)

Abgeleitet aus dem ERM in `erm.md`. PK = Primärschlüssel, FK = Fremdschlüssel.

```
rolle          (rolle_id PK, bezeichnung)

mitarbeiter    (mitarbeiter_id PK, vorname, nachname,
                rolle_id FK -> rolle)

abteilung      (abteilung_id PK, name)

zuordnung      (mitarbeiter_id PK/FK -> mitarbeiter,
                abteilung_id   PK/FK -> abteilung,
                gueltig_ab     PK,
                gueltig_bis)

zustaendigkeit (abteilung_id   PK/FK -> abteilung,
                mitarbeiter_id PK/FK -> mitarbeiter,
                art)
```

Hinweise:

- `zuordnung` hat einen zusammengesetzten Schlüssel mit `gueltig_ab`. So kann eine Person nach einer Pause erneut derselben Abteilung zugeordnet werden. `gueltig_bis` ist NULL, solange die Zuordnung aktuell ist.
- `art` in `zustaendigkeit` ist "Leitung" oder "Vertretung".

## Prüfung der 3. Normalform

**1. Normalform:** Alle Attribute sind atomar. Mehrfachzuordnungen stehen als eigene Zeilen in `zuordnung`, nicht als Liste in `mitarbeiter`.

**2. Normalform:** Nur `zuordnung` und `zustaendigkeit` haben zusammengesetzte Schlüssel.
- `gueltig_bis` hängt vom ganzen Schlüssel ab (Person, Abteilung und Beginn).
- `art` hängt von Abteilung und Person gemeinsam ab.
- Die übrigen Tabellen haben einen einzelnen Schlüssel und erfüllen die 2NF damit automatisch.

**3. Normalform:** In keiner Tabelle hängt ein Nichtschlüsselattribut von einem anderen Nichtschlüsselattribut ab.
- `mitarbeiter` speichert nur `rolle_id`, nicht den Rollennamen. Sonst gälte `rolle_id -> bezeichnung` als transitive Abhängigkeit.
- `zuordnung` und `zustaendigkeit` enthalten keine Namen von Personen oder Abteilungen, nur Schlüssel.
- Jeder Name steht genau einmal, in `mitarbeiter` oder `abteilung`.

## Nicht durch das Schema erzwungen

- "Jede Abteilung hat mindestens eine Leitung" lässt sich mit Fremdschlüsseln nicht sichern. Das wird über eine Kontrollabfrage geprüft (E2-6).
- "Abteilungsleitung" ist keine Rolle. Das Frontend leitet sie aus `zustaendigkeit` ab.

## Stand

Dies ist der Stand vor der Erweiterung um Anträge, Freigaben, Entscheidungen und Übergabe (E3-2).
