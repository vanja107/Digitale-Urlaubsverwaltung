# ERM Erweiterung Urlaubsprozess (E3-1)

Erweiterung des Personalstamms aus `erm.md` um Anträge, Freigaben, Entscheidungen und die Übergabe an die Verwaltung. Die Tabellen des Personalstamms bleiben unverändert.

Oben steht der bestehende Personalstamm (ABTEILUNG bis MITARBEITER), darunter die neuen Tabellen für den Urlaubsprozess.

```mermaid
erDiagram
  ABTEILUNG ||--o{ ZUORDNUNG : "umfasst"
  ABTEILUNG ||--|{ ZUSTAENDIGKEIT : "hat"
  ROLLE ||--o{ MITARBEITER : "hat"
  ZUORDNUNG }o--|| MITARBEITER : "ist zugeordnet"
  ZUSTAENDIGKEIT }o--|| MITARBEITER : "entscheidet als"
  MITARBEITER ||--o{ FREIGABE : "ist zuständig für"
  MITARBEITER ||--o{ ENTSCHEIDUNG : "trifft"
  MITARBEITER |o--o{ UEBERGABE : "bestätigt"
  ABTEILUNG ||--o{ FREIGABE : "betrifft"
  FREIGABE }|--|| ANTRAG : "benötigt"
  ENTSCHEIDUNG |o--|| ANTRAG : "erhält"
  UEBERGABE |o--|| ANTRAG : "wird übergeben"
  MITARBEITER ||--o{ ANTRAG : "stellt"
  ANTRAG ||--o| BENACHRICHTIGUNG : "löst aus"
  ANTRAG }o--|| STATUS : "hat"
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
  STATUS {
    int status_id PK
    string bezeichnung
  }
  ANTRAG {
    int antrag_id PK
    date beginn
    date ende
    datetime eingereicht_am
  }
  FREIGABE {
    int freigabe_id PK
    string ergebnis
    string begruendung
    datetime entschieden_am
  }
  ENTSCHEIDUNG {
    string ergebnis
    string begruendung
    datetime entschieden_am
  }
  BENACHRICHTIGUNG {
    datetime erstellt_am
    datetime gelesen_am
  }
  UEBERGABE {
    datetime uebergeben_am
    datetime uebernommen_am
  }
```

## Neue Entitäten

| Entität | Bedeutung | Bezug |
|---|---|---|
| STATUS | Die vier Bearbeitungsstände: Wartet auf Abteilungsleitungen, Wartet auf Geschäftsführung, Genehmigt, Abgelehnt | Regel 7 |
| ANTRAG | Ein Urlaubsantrag mit Beginn, Ende und Zeitpunkt der Einreichung | Regel 1 |
| FREIGABE | Eine Freigabe je beteiligter Abteilung. Sie speichert, wer beim Einreichen zuständig war und wie entschieden wurde. | Regel 2, 3 |
| ENTSCHEIDUNG | Die abschließende Entscheidung der Geschäftsführung | Regel 4 |
| BENACHRICHTIGUNG | Nachricht an die antragstellende Person nach der abschließenden Entscheidung | Regel 5 |
| UEBERGABE | Übergabe eines genehmigten Antrags an die Verwaltung und deren Bestätigung | Regel 6 |

## Kardinalitäten

| Beziehung | Kardinalität | Bedeutung |
|---|---|---|
| Mitarbeiter – Antrag | 1:0..n | Eine Person stellt beliebig viele Anträge, jeder Antrag gehört genau einer Person. |
| Status – Antrag | 1:0..n | Jeder Antrag hat genau einen Status. |
| Antrag – Freigabe | 1:1..n | Jeder Antrag hat mindestens eine Freigabe, je beteiligter Abteilung genau eine. |
| Abteilung – Freigabe | 1:0..n | Jede Freigabe gehört zu genau einer Abteilung. |
| Mitarbeiter – Freigabe | 1:0..n | Jede Freigabe hat genau eine zuständige Person. Eine Abteilungsleitung hat viele Freigaben. |
| Antrag – Entscheidung | 1:0..1 | Die Geschäftsführung entscheidet höchstens einmal. Fehlt die Entscheidung, wurde vorher abgelehnt oder es wird noch gewartet. |
| Mitarbeiter – Entscheidung | 1:0..n | Jede Entscheidung trifft genau eine Person der Geschäftsführung. |
| Antrag – Benachrichtigung | 1:0..1 | Nach der abschließenden Genehmigung oder Ablehnung entsteht genau eine Benachrichtigung. |
| Antrag – Übergabe | 1:0..1 | Nur genehmigte Anträge werden übergeben, jeder höchstens einmal. |
| Mitarbeiter – Übergabe | 0..1:0..n | Eine Person der Verwaltung bestätigt die Übernahme. Bis dahin ist keine Person eingetragen. |

ENTSCHEIDUNG, BENACHRICHTIGUNG und UEBERGABE haben keinen eigenen Schlüssel. Sie werden über den Antrag identifiziert, weil es zu jedem Antrag höchstens eine davon gibt.

## Begründung der Modellierung

- **Die zuständige Person steht in der Freigabe.** Sie wird beim Einreichen aus ZUSTAENDIGKEIT übernommen und danach nicht mehr geändert. Wechselt die Abteilungsleitung später, bleibt die Freigabe bei der festgehaltenen Person (Regel 2).
- **Freigabe und Entscheidung sind getrennt.** Die Freigaben der Abteilungen laufen parallel, die Entscheidung der Geschäftsführung kommt danach und gilt für den ganzen Antrag. So lässt sich prüfen, dass die Geschäftsführung erst nach allen Zustimmungen entscheidet (Regel 4).
- **`ergebnis` ist leer, solange noch nicht entschieden ist.** Sonst steht dort „zugestimmt“ oder „abgelehnt“. Bei „abgelehnt“ ist eine Begründung Pflicht (Annahme A7).
- **Die Benachrichtigung speichert keinen Text.** Antrag, Zeitraum, Entscheidung und Begründung stehen schon in ANTRAG, FREIGABE und ENTSCHEIDUNG und werden beim Abruf zusammengesetzt. Den Empfänger muss man nicht speichern, denn es ist immer die antragstellende Person.
- **Der Status wird im Antrag gespeichert**, obwohl er sich aus Freigaben und Entscheidung ableiten ließe. So bleiben die Abfragen einfach, zum Beispiel „alle Anträge, die auf die Geschäftsführung warten“. Das Backend ändert den Status in derselben Transaktion wie die Freigabe oder Entscheidung, damit beides zusammenpasst.
- **Die Übergabe hat zwei Zeitpunkte.** `uebergeben_am` wird bei der Genehmigung gesetzt, `uebernommen_am` und die bestätigende Person erst, wenn die Verwaltung bestätigt. Damit ist die Rückfrage R3 beantwortet.

## Annahmen

- Lehnt eine Abteilung ab, wird der Antrag sofort abgelehnt (Annahme A6). Die übrigen offenen Freigaben bleiben ohne Ergebnis. Eine Entscheidung der Geschäftsführung gibt es dann nicht.
- Beantragt eine Abteilungsleitung selbst Urlaub, wird die Freigabe ihrer Vertretung zugewiesen (Zuständigkeit mit `art` = Vertretung). **Achtung:** Das widerspricht Annahme A13. Das Team muss eine der beiden Stellen anpassen.
- Jede Person der Geschäftsführung darf abschließend entscheiden (Annahme A4). Wer entschieden hat, steht in ENTSCHEIDUNG.
- Fremdschlüssel und Datentypen kommen im Relationenmodell dazu (E3-2).
