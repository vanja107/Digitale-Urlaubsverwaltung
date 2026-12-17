# Projektplan Digitale Urlaubsverwaltung

Grundlage: Projektauftrag4.pdf, Mosaik IT Service GmbH. Stand: 17.12.2026.

**Annahmen:** Im Projektordner liegen noch keine eigenen Ergebnisse, deshalb beginnt der Plan bei null. Was schon fertig ist, direkt auf „Done“ setzen. Gerechnet ist mit 4 Personen. Die Aufwände sind Schätzungen in Unterrichtsstunden (UStd, 45 Minuten) für eine Person und sollten im Sprint Planning vom Team bestätigt werden.

## 1. Sprints und Termine

Der Auftrag gibt zwei Reviews vor, also gibt es zwei Sprints. Sprint 2 läuft über mehrere Blöcke und ist deshalb in drei Etappen geteilt.

| Abschnitt | Zeitraum | Ziel | Zeigbares Ergebnis |
|---|---|---|---|
| **Sprint 1** | bis Do 17.12. | Prozess verstanden, Personalstamm steht | Ist- und Soll-Modell, ERM, gefüllte SQLite-Datenbank mit Abfragen |
| **Sprint 2a** | Fr 18.12. bis Di 22.12. | Erster Durchstich durch alle Schichten | Antrag im Frontend einreichen, über die API speichern und wieder anzeigen |
| **Sprint 2b** | Di 16.2. bis Fr 26.2. | Alles fertig, auch die Auswertung | Kompletter Ablauf mit allen vier Rollen, Auswertung, Dokumente im Repository |
| **Sprint 2c** | bis Di 6.4. | Review Sprint 2 | Live-Demo und Retrospektive |

- **Sprint 1 enthält nur Analyse und Personalstamm**, weil dafür vor dem Review am 17.12. nur wenig Zeit war. Was nicht fertig wird, kommt in Sprint 2a.
- **Am 26.2. muss der Prototyp fertig sein.** Block 5 beginnt erst am 4.4. (Sonntag), vor dem Review bleibt also praktisch nur Montag, der 5.4.
- Danach folgen Klassenarbeit 2 (15.4.) und AP II (10.5.). Dort ist keine Projektarbeit eingeplant.

**Aufwand:** 42 Tasks mit zusammen 76 UStd.

| Abschnitt | Aufwand gesamt | A | B | C | D | Längste Kette abhängiger Tasks |
|---|---|---|---|---|---|---|
| Sprint 1 | 16 UStd | 4 | 4 | 5 | 3 | 7 UStd |
| Sprint 2a | 20 UStd | 5 | 6 | 5 | 4 | 13 UStd |
| Sprint 2b | 38 UStd | 10 | 9 | 10 | 9 | 17 UStd |
| Sprint 2c | 2 UStd | 0 | 0 | 0 | 2 | 2 UStd |
| **Summe** | **76 UStd** | **19** | **19** | **20** | **18** | |

- Vorgesehen sind 40-50 UStd, hier als Zeit pro Person verstanden. Der Rest ist für Meetings, gegenseitige Prüfung, Einarbeitung und Puffer.
- **Mehr Personen verkürzen die Ketten nicht:** Wer auf einen anderen Task wartet, prüft fertige Tasks oder arbeitet als Paar mit.
- **Sprint 2a ist eng:** Viele Tasks bauen aufeinander auf. Reicht die Zeit bis zum 22.12. nicht, wandern E4-5 und E5-3 an den Anfang von 2b.

## 2. Epics

| Epic | User Story | Priorität | Abschnitt |
|---|---|---|---|
| **E0 Projektorganisation** | Als Team möchten wir ein gemeinsames Repository und Board haben, damit jeder den Stand kennt. | hoch | 1 |
| **E1 Prozessanalyse** | Als Geschäftsführung möchte ich Ist- und Soll-Prozess sehen, damit klar ist, was besser wird. | hoch | 1 |
| **E2 Personalstamm-Datenbank** | Als Betrieb möchte ich Personen, Abteilungen und Zuständigkeiten sauber gespeichert haben, damit der Urlaubsprozess darauf aufbauen kann. | hoch | 1 |
| **E3 Datenbankerweiterung** | Als Verwaltung möchte ich Anträge, Freigaben und Übergaben nachvollziehen können, damit Rückfragen entfallen. | hoch | 2a |
| **E4 REST-API** | Als Antragsteller möchte ich, dass mein Antrag nach festen Regeln bearbeitet wird, damit keine Freigabe fehlt. | hoch | 2a, 2b |
| **E5 Benutzerschnittstelle** | Als Nutzer möchte ich je nach Rolle meine Anträge oder Aufgaben sehen, damit ich weiß, was zu tun ist. | hoch | 2a, 2b |
| **E6 Datenanalyse und ML** | Als Geschäftsführung möchte ich Urlaubsdaten ausgewertet bekommen, damit ich besser planen kann. | mittel | 2a, 2b |
| **E7 Test, Dokumentation, Präsentation** | Als Auftraggeber möchte ich ein getestetes und startbares System sehen, damit ich es abnehmen kann. | hoch | 2b, 2c |

## 3. Tasks

Ein Task dauert höchstens 2 UStd (90 Minuten) und gehört einer Person. „Nach“ nennt Tasks, die vorher fertig sein müssen, „Wer“ die zuständige Person aus Abschnitt 5. Lücken in den Nummern sind gestrichene oder zusammengelegte Tasks.

### E0 Projektorganisation

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E0-1 | Git-Repository mit Ordnern `docs`, `db`, `backend`, `frontend`, `auswertung` und Board mit Epics und Tasks einrichten | alle haben einmal gepusht, jeder Task aus Sprint 1 hat eine Person | 2 | - | 1 | C |
| E0-3 | Scrum-Rollen, Annahmen zum Betrieb und offene Fachfragen (Abschnitt 4) klären | Annahmen und Entscheidungen stehen in `docs` | 2 | - | 1 | D |

### E1 Prozessanalyse

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E1-2 | Ist-Prozess modellieren (z. B. BPMN) | Weg vom Formular bis zur Erfassung ist vollständig | 2 | E0-3 | 1 | A |
| E1-3 | Medienwechsel, Rückfragen und Verzögerungsursachen markieren | jede Schwachstelle ist im Modell gekennzeichnet | 1 | E1-2 | 1 | D |
| E1-4 | Soll-Prozess modellieren | parallele Prüfung, Warten auf alle, Geschäftsführung und Ablehnungsgrund sind enthalten, jede der 7 Geschäftsregeln ist auffindbar | 2 | E0-3, E1-2 | 1 | A |

### E2 Personalstamm-Datenbank

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E2-2 | ERM entwerfen: Mitarbeiter, Abteilung, Zuordnung (n:m), Zuständigkeit | Kardinalitäten sind eingetragen | 2 | - | 1 | B |
| E2-3 | Relationenmodell mit PK und FK in 3. Normalform ableiten, Zweck der Daten begründen | 3NF und bisheriger Nutzen der Daten sind schriftlich begründet | 2 | E2-2 | 1 | B |
| E2-4 | Skript zum Anlegen der Tabellen schreiben | Datenbank lässt sich neu erzeugen, Fremdschlüssel sind aktiv | 1 | E2-3 | 1 | C |
| E2-5 | Erfundene Stammdaten einfügen und mit Abfragen kontrollieren | mindestens 8 Personen, 3 Abteilungen, mehrere Mehrfachzuordnungen, Geschäftsführung und Verwaltung; „Wer leitet die Abteilungen von Person X?“ liefert das richtige Ergebnis | 2 | E2-4 | 1 | C |

### E3 Datenbankerweiterung

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E3-1 | ERM um Antrag, Freigabe, Entscheidung und Übergabe erweitern | zuständige Person ist je Freigabe gespeichert | 2 | E1-4, E2-3 | 2a | A |
| E3-2 | Relationenmodell erweitern, vorher und nachher gegenüberstellen | beide Stände liegen in `docs` | 1 | E3-1 | 2a | A |
| E3-3 | Skript um neue Tabellen erweitern, mit Zeitstempeln | Skript läuft auf dem vorhandenen Personalstamm | 2 | E3-2, E2-5 | 2a | B |

### E4 REST-API

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E4-1 | Schnittstelle festlegen: Pfade, JSON, Fehlercodes | Frontend kann danach unabhängig arbeiten | 2 | E3-1 | 2a | C |
| E4-2 | Flask-Grundgerüst mit Datenbankzugriff und Liste der Demo-Benutzer | API liefert Personen mit Rolle als JSON | 2 | E4-1, E2-5 | 2a | C |
| E4-3 | Antrag einreichen mit Datumsprüfung | ungültiges Datum und Ende vor Beginn ergeben Fehler 400 | 2 | E4-2, E3-3 | 2a | B |
| E4-4 | Beim Einreichen alle Abteilungen und Entscheidenden festhalten | Person mit 2 Abteilungen erzeugt 2 Freigaben | 2 | E4-3 | 2a | B |
| E4-5 | Eigene Anträge mit Status und fehlenden Freigaben abrufen | fremde Anträge erscheinen nicht | 1 | E4-4 | 2a | C |
| E4-6 | Offene Prüfaufgaben der gewählten Person abrufen | Geschäftsführung sieht nur vollständig freigegebene Anträge | 1 | E4-4 | 2b | B |
| E4-7 | Freigabe genehmigen oder mit Begründung ablehnen | Ablehnung ohne Grund und fremde oder doppelte Entscheidung werden abgewiesen | 2 | E4-6 | 2b | B |
| E4-8 | Statuswechsel umsetzen | Status wechselt erst nach der letzten Zustimmung zur Geschäftsführung | 2 | E4-7 | 2b | B |
| E4-9 | Abschließende Entscheidung der Geschäftsführung | zu frühe Entscheidung wird abgewiesen | 1 | E4-8 | 2b | B |
| E4-10 | Benachrichtigung speichern und abrufen | enthält Antrag, Zeitraum, Entscheidung und ggf. Begründung | 2 | E4-9 | 2b | B |
| E4-11 | Genehmigte Anträge für die Verwaltung abrufen, Übernahme bestätigen | wer und wann ist gespeichert | 2 | E4-9 | 2b | C |

### E5 Benutzerschnittstelle

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E5-2 | Konsole oder GUI wählen, Menü je Rolle skizzieren, Benutzerauswahl und Rollenwechsel bauen | Skizze ist abgestimmt, Wechsel klappt ohne Neustart | 2 | E1-4, E4-2 | 2a | D |
| E5-3 | Antrag einreichen und eigene Anträge anzeigen | läuft über die API, kein direkter Datenbankzugriff | 2 | E5-2, E4-5 | 2a | D |
| E5-4 | Prüfaufgaben anzeigen und entscheiden | gilt für Abteilungsleitung und Geschäftsführung | 2 | E5-2, E4-9 | 2b | D |
| E5-5 | Antragsdetails und Benachrichtigung anzeigen | sichtbar ist, wer entschieden hat und wer noch fehlt | 2 | E5-3, E4-10 | 2b | D |
| E5-6 | Ansicht der Verwaltung mit Bestätigung, verständliche Fehlermeldungen im ganzen Frontend | bestätigter Antrag ist als übernommen markiert, falsche Eingabe oder gestoppte API führt nicht zum Absturz | 2 | E5-4, E5-5, E4-11 | 2b | D |

### E6 Datenanalyse und ML

Vorschlag für die Fragestellung: **„Hängt die Genehmigungsdauer von der Zahl der beteiligten Abteilungen und vom Monat ab?“** Sie passt direkt zum Prozess, weil auf alle Abteilungen gewartet werden muss. Methoden: Median, Streuung und Regression.

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E6-2 | Fragestellung, Methode und Regeln für synthetische Daten festlegen | Frage ist mit Daten überprüfbar, Annahmen zu Saison, Dauer und Zufall sind dokumentiert | 2 | - | 2a | A |
| E6-3 | Datengenerator schreiben (z. B. 3 Jahre, 80 Personen) | gleicher Startwert ergibt gleiche Daten, getrennt von der Demo-Datenbank | 2 | E6-2, E3-2 | 2b | A |
| E6-4 | Häufigkeiten, Median und Streuung berechnen | Tabelle je Abteilungszahl und Monat liegt vor | 2 | E6-3 | 2b | A |
| E6-5 | Regression trainieren und prüfen | Fehler auf Testdaten ist mit einer einfachen Schätzung (Median) verglichen | 2 | E6-4 | 2b | A |
| E6-6 | Grafiken erstellen | Achsen und Einheiten sind beschriftet | 2 | E6-4, E6-5 | 2b | A |
| E6-7 | Auswertung schreiben: Methode, Ergebnis, Interpretation, Empfehlungen | Hinweis enthalten, dass die Daten künstlich sind und nur eingebaute Muster zeigen | 2 | E6-6 | 2b | A |
| E6-8 | Auswertung in die Anwendung einbinden | Ergebnis ist über API und Frontend abrufbar | 2 | E6-5, E4-2, E5-2 | 2b | C |

### E7 Test, Dokumentation, Präsentation

| ID | Task | Fertig, wenn | UStd | Nach | Abschnitt | Wer |
|---|---|---|---|---|---|---|
| E7-1 | Testfälle aus den 7 Geschäftsregeln ableiten | je Regel mindestens ein Gut- und ein Fehlerfall | 1 | E1-4 | 2b | D |
| E7-2 | API-Tests schreiben | alle Testfälle laufen automatisch durch | 2 | E7-1, E4-10, E4-11 | 2b | C |
| E7-3 | Kompletten Ablauf mit allen Rollen von Hand testen | Genehmigung und Ablehnung sind protokolliert | 1 | E5-6 | 2b | B |
| E7-4 | Gefundene Fehler beheben | keine offenen Fehler im Kernprozess | 2 | E7-2, E7-3 | 2b | C |
| E7-5 | README mit Startanweisung schreiben, Dokumente mit dem Code abgleichen | eine andere Person startet das System nur damit, alle geforderten Dokumente liegen im Repository | 2 | E7-4, E6-7 | 2b | C |
| E7-7 | Präsentation und Demo-Ablauf vorbereiten | Live-System steht im Mittelpunkt | 2 | E7-4, E6-7 | 2b | D |
| E7-8 | Generalprobe und Projekt-Retrospektive | Demo läuft auf dem Vorführrechner; gut/schlecht, erreicht/nicht erreicht und Ideen fürs Folgeprojekt sind notiert | 2 | E7-7 | 2c | D |

## 4. Offene Fachfragen für E0-3

Der Auftrag lässt diese Punkte offen. Das Team muss sie entscheiden und begründen.

| Frage | Vorschlag |
|---|---|
| Was passiert, wenn eine Abteilung ablehnt? | Der Antrag ist sofort abgelehnt, offene Freigaben entfallen. |
| Was passiert, wenn eine Abteilungsleitung selbst Urlaub beantragt? | Eine Vertretung entscheidet, niemand genehmigt sich selbst. |
| Wer entscheidet über Urlaub der Geschäftsführung? | Im Prototyp nicht vorgesehen, als Annahme dokumentieren. |
| Die Abteilungsleitung wechselt während der Prüfung? | Es bleibt bei der beim Einreichen festgehaltenen Person (Regel 2). |
| Darf der Beginn in der Vergangenheit liegen? Dürfen sich Anträge überschneiden? | Beides zurückweisen. |
| Werden Resturlaub und Feiertage berechnet? | Nein, das ist nicht gefordert. Idee fürs Folgeprojekt. |
| Wie wird benachrichtigt? | Nachricht in der Anwendung, kein E-Mail-Versand. |

## 5. Arbeitsteilung

Scrum Master und Product Owner arbeiten als Entwickler mit. Die Buchstaben stehen für euch vier, tragt eure Namen selbst ein. Die genaue Zuordnung steht in der Spalte „Wer“.

| Abschnitt | Person A | Person B | Person C | Person D |
|---|---|---|---|---|
| Sprint 1 | Ist- und Soll-Prozess | ERM, Relationenmodell | Repository, Board, Datenbankskript, Stammdaten | Annahmen, Fachfragen, Schwachstellen |
| Sprint 2a | Datenmodell erweitern, Fragestellung ML | Neue Tabellen, Antrag einreichen | Schnittstelle, Flask-Grundgerüst | Frontend |
| Sprint 2b | Auswertung und ML | Freigaben, Status, Benachrichtigung | Verwaltung, API-Tests, Fehlerbehebung, README | Frontend, Testfälle, Präsentation |
| Sprint 2c | unterstützt | unterstützt | unterstützt | Generalprobe, Retrospektive |

- E0-3 (Fachfragen), Generalprobe und Retrospektive macht das ganze Team. Die genannte Person bereitet vor und schreibt das Ergebnis auf.
- Jeder Task wird von einer zweiten Person geprüft. So kennen alle auch die Teile, die in Klassenarbeit 2 vorkommen.

**Wenn die Zeit knapp wird:** zuerst E6-8 und eine grafische Oberfläche streichen. Nicht streichen: die Geschäftsregeln (E4-3 bis E4-11), die Auswertung (E6-2 bis E6-7) und die README.

## 6. Arbeitsweise

- **Daily:** zu Beginn jedes Projekttags, höchstens 15 Minuten. Was ist fertig, was kommt heute, wo hakt es?
- **Review und Retrospektive:** am Ende jedes Sprints als Termin, nicht als Task. Ergebnis kurz in `docs` festhalten.
- **Board:** Backlog, To Do, In Progress, Review, Done. Höchstens ein Task pro Person in „In Progress“.
- **Definition of Done:** Das „Fertig, wenn“ ist erfüllt, eine zweite Person hat geprüft, das Ergebnis ist im Repository.

## 7. Abdeckung der Geschäftsregeln

| Regel | Umgesetzt in |
|---|---|
| 1 Datumsprüfung | E4-3 |
| 2 Abteilungen und Entscheidende festhalten | E3-1, E4-4 |
| 3 Parallele Prüfung, alle müssen zustimmen | E4-6, E4-7, E4-8 |
| 4 Geschäftsführung erst danach | E4-8, E4-9 |
| 5 Benachrichtigung | E4-10, E5-5 |
| 6 Übergabe an die Verwaltung | E4-11, E5-6 |
| 7 Vier Bearbeitungsstände | E4-8 |
