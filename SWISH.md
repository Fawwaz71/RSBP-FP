# Run the Prolog version in SWISH (local, on Windows)

SWISH is the web version of SWI-Prolog. These steps run it on your own computer
at http://localhost:3050/ and test `prolog/pc_checker_swish.pl` in it.

## A. Install SWI-Prolog
1. Download the **Microsoft Windows (64 bit)** installer from https://www.swi-prolog.org/download/stable
2. Run it. On the **Install Options** page choose **Add swipl to the system PATH for current user** and keep **Open .pl files with swipl** checked. Keep the defaults on the other pages.
3. Open a **new** Command Prompt and run `swipl --version`. It should print the version.

## B. Get SWISH
4. Check Git with `git --version`. If that fails, install Git from https://git-scm.com/download/win
5. In Command Prompt:
   ```
   cd /d "D:\Document\Makna\Sem5_Knowledge based engineering\test"
   git clone https://github.com/SWI-Prolog/swish.git
   cd swish
   git submodule update --init
   ```
6. Download https://www.swi-prolog.org/download/swish/swish-node-modules.zip into the `swish` folder.
7. Right-click the zip → **Extract All…** and set the destination to the `swish` folder itself (not a new subfolder).
8. Check that `swish\web\node_modules` exists.

## C. Start SWISH
9. In the `swish` folder run `swipl run.pl` and wait for `Started server at http://localhost:3050/`. Keep this window open.
10. Open http://localhost:3050/ in your browser.

## D. Test the program
11. Open `prolog\pc_checker_swish.pl` in Notepad, press Ctrl+A, then Ctrl+C.
12. In SWISH, click into the Program editor on the left, select everything and paste (Ctrl+V).
13. In the query box (bottom right) type `run_all_tests.` and click **Run!**. The end should read:
    ```
    53/53 passed
    Knowledge graph: accuracy 100%, fail precision 100%, recall 100%
    Socket-only baseline: accuracy 51%, fail precision 67%, recall 12%
    ```
14. Try one build:
    ```
    build_check([cpu-cpu13, motherboard-mb07], Check, Status, Reason).
    ```
    The first answer is CPU socket = fail ("AM5 does not fit AM4"); click **Next** for BIOS support = fail ("B550 does not support Zen 4").

## Other queries
- `check_build(Build, Results).` all checks of a build as one list
- `build_verdict(Build, Verdict).` the worst status of a build
- A build lists the chosen parts by id, e.g.
  `[cpu-cpu13, motherboard-mb07, ram-[ram01], ssd-[ssd01], gpu-gpu01, psu-psu20, case-case01, cooler-cool03]`
  (RAM and SSD take a list). The ids are in `data/*.csv` and `prolog/facts.pl`.

After changing a CSV file, `rules.pl` or `tests.pl`, run `swipl make_facts.pl` in `prolog/` and paste the new `pc_checker_swish.pl` again.
