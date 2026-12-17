# ERM Personalstamm (E2-2)

Entity-Relationship-Modell der bestehenden Personalstamm-Datenbank der Mosaik IT Service GmbH (fiktiv).

```mermaid
erDiagram
  ROLLE ||--o{ MITARBEITER : "hat"
  MITARBEITER ||--o{ ZUORDNUNG : "ist zugeordnet"
  ABTEILUNG ||--o{ ZUORDNUNG : "umfasst"
  MITARBEITER ||--o{ ZUSTAENDIGKEIT : "entscheidet als"
  ABTEILUNG ||--|{ ZUSTAENDIGKEIT : "hat"

  ROLLE {
    int rolle_id PK
    string bezeichnung
  }
  MITARBEITER {
    int mitarbeiter_id PK
    string vorname
    string nachname
  }
  ABTEILUNG {
    int abteilung_id PK
    string name
  }
  ZUORDNUNG {
    date gueltig_ab
    date gueltig_bis
  }
  ZUSTAENDIGKEIT {
    string art
  }
```

## Kardinalitäten

| Beziehung | Kardinalität | Bedeutung |
|---|---|---|
| Rolle – Mitarbeiter | 1:n | Jede Person hat genau eine Rolle. Eine Rolle haben beliebig viele Personen. |
| Mitarbeiter – Abteilung (über Zuordnung) | n:m | Eine Person kann mehreren Abteilungen angehören, eine Abteilung hat mehrere Personen. |
| Abteilung – Zuständigkeit | 1:1..n | Jede Abteilung hat mindestens eine zuständige Person. |
| Mitarbeiter – Zuständigkeit | 1:0..n | Eine Person kann für mehrere Abteilungen zuständig sein. |

Die Zuordnung und die Zuständigkeit sind Beziehungen mit eigenen Attributen und deshalb als eigene Entitäten dargestellt.

## Annahmen

- Rollen: Mitarbeiter, Geschäftsführung, Verwaltung. Die Abteilungsleitung ist keine Rolle, sie ergibt sich aus der Zuständigkeit (`art` = Leitung oder Vertretung).
- Die Zuordnung hat einen Gültigkeitszeitraum (`gueltig_ab`, `gueltig_bis`), weil beim Einreichen eines Antrags die aktuell zugeordneten Abteilungen gelten (Geschäftsregel 2). `gueltig_bis` ist leer, solange die Zuordnung aktuell ist.
- Geschäftsführung und Verwaltung gehören keiner Abteilung an.
- Fremdschlüssel erscheinen erst im Relationenmodell (siehe `relationenmodell.md`).
