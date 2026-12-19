# PC compatibility checker (Prolog)

The knowledge base and the rules are Prolog. The app only shows them:
every check, replacement and graph link comes from a Prolog query (through
SWI-Prolog's Python bridge, `janus-swi`). No Neo4j is needed.

## Run the UI program
1. Install SWI-Prolog (see `SWISH.md`, part A).
2. `pip install -r requirements.txt`
3. `python app.py`

`app.py` finds the SWI-Prolog folder by itself (it asks `swipl` on the PATH, or the Windows registry).

## Run the tests
1. `cd prolog`
2. `swipl main.pl`
3. `?- run_all_tests.` runs the 53 worked examples.
4. One build, one answer per check:
   `?- build_check([cpu-cpu13, motherboard-mb07], Check, Status, Reason).`

After changing a CSV file, `rules.pl` or `tests.pl`, run `swipl make_facts.pl` (in `prolog/`) to rebuild `facts.pl` and `pc_checker_swish.pl`, then press **Reload KB** in the app.

To run the Prolog program in SWISH, see `SWISH.md`.

## Files
- `data/` knowledge sources, 30 parts per type, column names as in the proposal; `;` between columns, `|` between the values of a list in one cell
- `sources.txt` where every value in `data/` comes from
- `app.py` user interface; asks Prolog for every answer
- `prolog/facts.pl` the CSV data as Prolog facts, e.g. `uses_socket(cpu13, 'AM5').` Made by `make_facts.pl`; do not edit by hand
- `prolog/rules.pl` the 17 compatibility checks, the socket-only baseline, the replacement finder and the links drawn in the app
- `prolog/tests.pl` the 53 worked examples and `run_all_tests`
- `prolog/main.pl` loads `facts.pl`, `rules.pl` and `tests.pl` in SWI-Prolog
- `prolog/make_facts.pl` rebuilds `facts.pl` and `pc_checker_swish.pl` from `data/`, `rules.pl` and `tests.pl`
- `prolog/pc_checker_swish.pl` `facts.pl` + `rules.pl` + `tests.pl` in one file, to paste into SWISH
- `SWISH.md` how to run the Prolog program in a local SWISH

Not included yet: expert validation.
