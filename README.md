# PC compatibility checker

## Run
1. Start a local database in Neo4j Desktop.
2. `pip install -r requirements.txt`
3. Set the password: PowerShell `$env:NEO4J_PASSWORD="yourpassword"`, macOS/Linux `export NEO4J_PASSWORD=yourpassword`
4. `python graph.py` loads the CSVs (it deletes and recreates nodes labelled Entity).
5. `python evaluate.py`
6. `streamlit run app.py`

Without Neo4j (testing only): `python evaluate.py --offline`, or set `OFFLINE=1` before Streamlit.

## Files
- `data/` knowledge sources, 30 parts per type, column names as in the proposal; `;` between columns, `|` between the values of a list in one cell (edit these, then rerun `graph.py`)
- `data_old/` the previous CSVs
- `sources.txt` where every value in `data/` comes from
- `images/` one folder per part type, one picture per part (file name = part id + name); `download_images.py` fills it from `image_pages.csv`, log in `images/download_log.csv`
- `graph.py` knowledge representation and Neo4j load/read
- `rules.py` reasoning, baseline and replacements
- `app.py` user interface
- `evaluate.py` test cases and metrics

Rules run in Python over the graph read from Neo4j, not as one Cypher query per rule.
Not included yet: GDS analyses, expert validation.
