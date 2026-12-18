# Medienwechsel, Rückfragen und Verzögerungsursachen im Urlaubsantrag-Prozess

**Betrieb:** Mosaik IT Service GmbH (fiktiv, siehe Annahmen B1 bis B8)
**Arbeitspaket:** Prozessanalyse, Kennzeichnung der Schwachstellen im Ist-Prozess

---

## 1. Annahmen

Die folgenden Punkte sind eigene Annahmen.

| ID | Annahme | Status |
|----|---------|--------|
| I1 | Das Urlaubsformular liegt als Datei vor (z. B. Word oder PDF) und wird per E-Mail verschickt. | Bestätigt durch Team |
| I2 | Die Abteilungsleitungen werden **nacheinander** per E-Mail angeschrieben, nicht gleichzeitig. | Bestätigt durch Team |
| I3 | Die Prüfung der Abteilungsleitungen erfolgt mit eigenen Listen oder Kalendern. Es gibt kein gemeinsames System. | Annahme |
| I4 | Die Geschäftsführung erhält die Anträge per E-Mail, meist als Sammelweiterleitung. | Annahme |
| I5 | Die Verwaltung trägt den Urlaub manuell im Personalverfahren ein. | Annahme |
| I6 | Abgelehnte Anträge werden in einer Liste oder Datei dokumentiert. | Annahme |

---

## 2. Ablauf (Ist)

| Schritt | Akteur | Tätigkeit | Medium |
|---------|--------|-----------|--------|
| 1 | Antragsteller/in | Formular ausfüllen (Zeitraum angeben) | Formular (I1) |
| 2 | Antragsteller/in | Formular per E-Mail an die Abteilungsleitungen senden | **E-Mail** (M1) |
| 3 | Abteilungsleitung 1 | Prüft Kundenaufträge, Vertretung und Abwesenheiten | Eigene Liste, Kalender (I3) |
| 4 | Abteilungsleitung 1 | Antwortet per E-Mail | **E-Mail** (M2) |
| 5 | Abteilungsleitung 2, 3 | Gleiche Prüfung, nacheinander (I2) | E-Mail, Liste (I3) |
| 6 | Antragsteller/in | Wartet und prüft, wer schon zugestimmt hat | **Nachfrage** (R1) |
| 7 | Alle Abteilungen | Alle Zustimmungen liegen vor | — |
| 8 | Letzte beteiligte Abteilung | Leitet den Antrag an die Geschäftsführung weiter | **E-Mail** (M3) |
| 9 | Geschäftsführung | Entscheidet abschließend | Eigene Entscheidung (I4) |
| 10 | Geschäftsführung | Teilt die Entscheidung mit. Genehmigte Anträge gehen danach an die Verwaltung | **E-Mail** (M4) |
| 11a | Verwaltung | Bei Genehmigung: erfasst den Urlaub im Personalverfahren | **Medienbruch** E-Mail → Personalverfahren (M5, I5) |
| 11b | Verwaltung oder Antragsteller/in | Bei Ablehnung: Dokumentation und Begründung | Liste (I6), E-Mail (M4) |

---

## 3. Medienwechsel (M)

| ID | Wechsel | Problem |
|----|---------|---------|
| M1 | Formular (Datei) → E-Mail | Antrag liegt danach nur im Postfach, kein Bearbeitungsstand |
| M2 | E-Mail → Eigene Liste oder Kalender der Abteilungsleitung | Doppelte Erfassung, Übertragungsfehler möglich |
| M3 | E-Mail → Weiterleitung an die Geschäftsführung | Manuelle Weiterleitung, Gefahr, dass Anträge übersehen werden |
| M4 | E-Mail → Dokumentation (Liste) bei Ablehnung | Begründung nicht zentral abrufbar |
| M5 | E-Mail → Personalverfahren | Manuelle Übertragung, zwei Systeme ohne Verbindung |

---

## 4. Rückfragen (R)

Die Rückfragen aus dem Projektauftrag sind die Hauptursache für Mehraufwand.

| ID | Rückfrage | Warum sie entsteht |
|----|-----------|--------------------|
| R1 | „Wer hat bereits entschieden?" | Kein gemeinsamer Bearbeitungsstand, Status nur im Postfach |
| R2 | „Welche Freigabe fehlt noch?" | Keine Übersicht, welche Abteilungen beteiligt sind |
| R3 | „Hat die Verwaltung den genehmigten Antrag erhalten?" | Keine Empfangsbestätigung bei der Übergabe |

---

## 5. Mögliche Ursachen für Verzögerungen (V)

| ID | Ursache | Wirkung | Bezug |
|----|---------|---------|-------|
| V1 | Abteilungen werden nacheinander angeschrieben | Verlängert die Wartezeit | I2 |
| V2 | Abwesenheit einer Abteilungsleitung (z. B. durch eigenen Urlaub) | Antrag bleibt liegen, bis die Person zurück ist | I3 |
| V3 | Keine Übersicht über den Status | Nachfragen per Telefon oder E-Mail kosten Zeit | R1, R2 |
| V4 | Geschäftsführung als letzter Schritt | Engpass, weil alle Anträge bei einer Person landen | I4 |
| V5 | Manuelle Weiterleitung und Übertragung | Antrag kann übersehen werden | M3, M5 |
| V6 | Kundenaufträge oder Vertretungen müssen erst geklärt werden | Entscheidung hängt von Rückfragen ab | B5 |
