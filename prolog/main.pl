/*  main.pl -- load the PC build checker in SWI-Prolog on your computer.

    From this folder:   swipl main.pl
    Then try:           ?- run_all_tests.
                        ?- build_check([cpu-cpu13, motherboard-mb07], Check, Status, Reason).

    After changing a CSV file, run  swipl make_facts.pl  first.
*/

:- consult([facts, rules, tests]).
