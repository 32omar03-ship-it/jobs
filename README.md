# 🎨 Grafik-Jobs Radar — Sulzbach am Taunus (30 km)

Täglich automatisch aktualisierte Liste aller **neuen** Stellen für Grafikdesigner,
Mediengestalter, Art Director, Kommunikationsdesigner und Grafiker im Umkreis von
**30 km um Sulzbach am Taunus** (deckt Frankfurt am Main, Eschborn, Wiesbaden,
Hofheim, Kronberg, Bad Soden, Neu-Isenburg, Offenbach-Rand usw. ab).

Jede Zeile enthält: **Titel · Firma · Ort · Entfernung von Sulzbach (km) · Veröffentlicht am · Link zum Job.**

Datenquelle: Jobbörse der Bundesagentur für Arbeit (offizielle, kostenlose API).
Die Entfernung liefert die API als Luftlinie vom Suchzentrum Sulzbach (Taunus).

## Benutzung

### Täglich im Browser (empfohlen)

1. Repository ist angelegt: `lion32033/jobs`. Push und Workflow sind eingerichtet.
2. **Settings → Pages → Branch `main`, Ordner `/output`** aktivieren (einmalig, ca. 1 Minute).
3. Danach ist die tägliche Job-Liste dauerhaft erreichbar unter:
   **https://lion32033.github.io/jobs/**

Das Repository kann jederzeit über **Code → Download ZIP** als Zip-Datei geladen werden.

Die HTML-Seite hat eine Suche (Titel, Firma, Beruf), einen Ortsfilter und ist
mobilfreundlich. Neue Stellen des Tages stehen oben und sind mit „NEU" markiert.

### Lokal

**Windows (einfachste Variante):** Projektordner herunterladen (Code → Download ZIP, entpacken),
dann einfach **`run.bat` doppelklicken**. Die Liste wird aktualisiert und der Browser öffnet sich.

**Konsole (Windows/macOS/Linux):**

```bash
python agent.py       # Windows
python3 agent.py      # macOS/Linux
```

Erzeugt `output/index.html`, `output/jobs.md` und `output/jobs.csv`.

Für tägliche Lokal-Ausführung (Linux/macOS, 07:30):

```bash
crontab -e
# 30 7 * * * cd /pfad/zu/grafik-jobs-agent && python3 agent.py
```

Unter Windows geht das mit der Aufgabenplanung (`taskschd.msc`): neue Aufgabe →
täglich 07:30 → Aktion: `run.bat` im Projektordner.

## Wie „neu" bestimmt wird

`data/seen.json` merkt sich jede bereits gesehene Stellen-Referenznummer.
Beim ersten Lauf werden alle aktuell gefundenen Stellen angezeigt (Baselinie);
jeder weitere Lauf zeigt nur die Stellen als „NEU", die seit dem letzten Lauf
dazugekommen sind. Verschwindende Stellen werden nach 60 Tagen aus dem Speicher entfernt.

## Anpassen

Konstanten oben in `agent.py`:

| Konstante | Bedeutung |
|---|---|
| `KEYWORDS` | gesuchte Berufsbezeichnungen |
| `CENTER` | Suchzentrum (`"Sulzbach (Taunus)"`) |
| `RADIUS_KM` | Umkreis in km (Standard 30) |

Hinweis: Der 30-km-Radius um Sulzbach reicht knapp nach Rheinland-Pfalz (z. B. Mainz).
Solche Treffer sind bewusst enthalten, weil sie zur „Region" gehören. Falls nur Hessen
gewünscht ist, lässt sich in `normalize()` ein Filter auf `region == "HESSEN"` ergänzen.
