/*  tests.pl -- the 53 worked examples from the proposal (v12, Sections 4.1-4.9),
    the same cases and expected results as evaluate.py.

    worked_example(Place, Build, Check, Expected)

    Query:  run_all_tests.
*/

% AMD Ryzen 5 7600 + MSI B550M PRO-VDH WIFI
worked_example('Ex1', [cpu-cpu13, motherboard-mb07], 'CPU socket', fail).
% MSI B550M PRO-VDH WIFI + Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200
worked_example('Ex1', [motherboard-mb07, ram-[ram01]], 'Memory type', ok).
% MSI B550M PRO-VDH WIFI + Cooler Master MasterBox Q300L
worked_example('Ex1', [motherboard-mb07, case-case15], 'Motherboard size', ok).
% MSI MAG A650BN + Cooler Master MasterBox Q300L
worked_example('Ex1', [psu-psu13, case-case15], 'PSU size', ok).
% Intel Core i5-12400F + MSI B550M PRO-VDH WIFI + Corsair Vengeance 32 GB (2 x 16 GB) DDR5-6000
worked_example('Ex2', [cpu-cpu20, motherboard-mb07, ram-[ram03]], 'Memory type', fail).
% Intel Core i5-12400F + MSI PRO B650M-A WIFI + Corsair Vengeance 32 GB (2 x 16 GB) DDR5-6000
worked_example('Ex2', [cpu-cpu20, motherboard-mb10, ram-[ram03]], 'Memory type', ok).
% Intel Core i5-12400F + MSI PRO B760M-A WIFI DDR4 + Corsair Vengeance 32 GB (2 x 16 GB) DDR5-6000
worked_example('Ex2', [cpu-cpu20, motherboard-mb24, ram-[ram03]], 'CPU socket', ok).
% Intel Core i5-12400F + MSI PRO B760M-A WIFI DDR4 + Corsair Vengeance 32 GB (2 x 16 GB) DDR5-6000
worked_example('Ex2', [cpu-cpu20, motherboard-mb24, ram-[ram03]], 'Memory type', fail).
% Intel Core i5-12400F + MSI PRO B760M-A WIFI + Corsair Vengeance 32 GB (2 x 16 GB) DDR5-6000
worked_example('Ex2', [cpu-cpu20, motherboard-mb25, ram-[ram03]], 'Memory type', ok).
% Apex SL-275TFX + Cooler Master MasterBox Q300L
worked_example('4.1 PSU size', [psu-psu01, case-case15], 'PSU size', fail).
% MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + Cooler Master MasterBox Q300L
worked_example('4.2 GPU length', [gpu-gpu01, case-case15], 'GPU length', ok).
% XFX Mercury OC RGB V2 (Radeon RX 9070 XT) + Cooler Master MasterBox Q300L
worked_example('3c edge', [gpu-gpu10, case-case15], 'GPU length', ok).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + Apex SL-275TFX
worked_example('4.2 power', [cpu-cpu13, gpu-gpu01, psu-psu01], 'Power', fail).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + EVGA 500 W1
worked_example('4.2 power', [cpu-cpu13, gpu-gpu01, psu-psu12], 'Power', warning).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + MSI MAG A650BN
worked_example('4.2 power', [cpu-cpu13, gpu-gpu01, psu-psu13], 'Power', ok).
% Intel Core i5-12400F + MSI PRO B660M-A DDR4
worked_example('Ex3', [cpu-cpu20, motherboard-mb20], 'BIOS support', ok).
% Intel Core i5-13400F + MSI PRO B660M-A DDR4
worked_example('Ex3', [cpu-cpu23, motherboard-mb20], 'BIOS support', warning).
% Intel Core i5-13400F + MSI PRO B760M-A WIFI
worked_example('Ex3', [cpu-cpu23, motherboard-mb25], 'BIOS support', warning).
% AMD Ryzen 7 7800X3D + MSI PRO B650M-A WIFI
worked_example('4.4 X3D', [cpu-cpu14, motherboard-mb10], 'BIOS support', warning).
% AMD Ryzen 5 5600 + MSI B550M PRO-VDH WIFI
worked_example('4.3 swap', [cpu-cpu11, motherboard-mb07], 'BIOS support', warning).
% MSI B550M PRO-VDH WIFI + Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200
worked_example('Ex4', [motherboard-mb07, ram-[ram01]], 'RAM slots', ok).
% MSI B550M PRO-VDH WIFI + Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200
worked_example('Ex4', [motherboard-mb07, ram-[ram01]], 'RAM capacity', ok).
% MSI B550M PRO-VDH WIFI + Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200 + Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200
worked_example('Ex4', [motherboard-mb07, ram-[ram01, ram01]], 'RAM kits', warning).
% MSI B550M PRO-VDH WIFI + Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200 + Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200
worked_example('Ex4', [motherboard-mb07, ram-[ram01, ram01]], 'RAM slots', ok).
% MSI A520M-A PRO + Corsair Vengeance LPX 32 GB (4 x 8 GB) DDR4-3200
worked_example('Ex4', [motherboard-mb06, ram-[ram02]], 'RAM slots', fail).
% MSI PRO A620M-E + Corsair Vengeance 128 GB (2 x 64 GB) DDR5-6400
worked_example('Ex4', [motherboard-mb09, ram-[ram04]], 'RAM capacity', fail).
% MSI PRO A620M-E + Corsair Vengeance 128 GB (2 x 64 GB) DDR5-6400
worked_example('Ex4', [motherboard-mb09, ram-[ram04]], 'RAM slots', ok).
% MSI B550M PRO-VDH WIFI + Samsung 970 Evo Plus 1000 GB
worked_example('Ex5', [motherboard-mb07, ssd-[ssd01]], 'M.2 slots', ok).
% MSI B550M PRO-VDH WIFI + Crucial MX500 1000 GB
worked_example('Ex5', [motherboard-mb07, ssd-[ssd15]], 'M.2 slots', ok).
% MSI B550M PRO-VDH WIFI + Micron 7400 PRO 1920 GB
worked_example('Ex5', [motherboard-mb07, ssd-[ssd28]], 'M.2 slots', fail).
% MSI B550M PRO-VDH WIFI + Samsung 970 Evo Plus 1000 GB + Crucial MX500 1000 GB
worked_example('Ex6', [motherboard-mb07, ssd-[ssd01, ssd15]], 'M.2 slots', ok).
% MSI B550M PRO-VDH WIFI + Crucial MX500 1000 GB + Crucial MX500 1000 GB
worked_example('Ex6', [motherboard-mb07, ssd-[ssd15, ssd15]], 'M.2 slots', fail).
% MSI B550M PRO-VDH WIFI + Samsung 970 Evo Plus 1000 GB + Samsung 970 Evo Plus 1000 GB + Samsung 970 Evo Plus 1000 GB
worked_example('Ex6', [motherboard-mb07, ssd-[ssd01, ssd01, ssd01]], 'M.2 slots', fail).
% AMD Ryzen 5 7600 + Thermalright Peerless Assassin 120 SE
worked_example('Ex7', [cpu-cpu13, cooler-cool03], 'Cooler socket', ok).
% Cooler Master MasterBox Q300L + Thermalright Peerless Assassin 120 SE
worked_example('Ex7', [case-case15, cooler-cool03], 'Cooler height', ok).
% Cooler Master MasterBox Q300L + Noctua NH-D15
worked_example('Ex7', [case-case15, cooler-cool01], 'Cooler height', fail).
% Intel Core i5-13400F + AMD Wraith Prism
worked_example('Ex7', [cpu-cpu23, cooler-cool05], 'Cooler socket', fail).
% Cooler Master MasterBox Q300L + ARCTIC Liquid Freezer III Pro 360
worked_example('Ex7', [case-case15, cooler-cool26], 'Radiator', fail).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + MSI MAG A750BN PCIE5
worked_example('Ex8', [cpu-cpu13, gpu-gpu01, psu-psu14], 'GPU plugs', ok).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + MSI MAG A650BN
worked_example('Ex8', [cpu-cpu13, gpu-gpu01, psu-psu13], 'GPU plugs', ok).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + EVGA 400 N1
worked_example('Ex8', [cpu-cpu13, gpu-gpu01, psu-psu11], 'GPU plugs', fail).
% AMD Ryzen 5 7600 + NVIDIA Founders Edition (GeForce RTX 4080) + MSI MAG A750BN PCIE5
worked_example('Ex8', [cpu-cpu13, gpu-gpu07, psu-psu14], 'GPU plugs', fail).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + MSI MAG A750BN PCIE5
worked_example('Ex8', [cpu-cpu13, gpu-gpu01, psu-psu14], 'Power', ok).
% AMD Ryzen 5 7600 + MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + EVGA 400 N1
worked_example('Ex8', [cpu-cpu13, gpu-gpu01, psu-psu11], 'Power', warning).
% AMD Ryzen 5 7600 + NVIDIA Founders Edition (GeForce RTX 4080) + MSI MAG A750BN PCIE5
worked_example('Ex8', [cpu-cpu13, gpu-gpu07, psu-psu14], 'Power', ok).
% MSI MAG A650BN + Cooler Master MasterBox Q300L
worked_example('Ex9', [psu-psu13, case-case15], 'PSU length', ok).
% Corsair HX1500i (2025) + Cooler Master MasterBox Q300L
worked_example('Ex9', [psu-psu17, case-case15], 'PSU length', fail).
% Corsair HX1500i (2025) + Corsair 4000D Airflow
worked_example('Ex9', [psu-psu17, case-case01], 'PSU length', warning).
% MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + Fractal Design Node 304
worked_example('Ex9', [gpu-gpu01, case-case19], 'GPU thickness', ok).
% MSI VENTUS 3X OC (GeForce RTX 4070 Ti SUPER) + Fractal Design Node 304
worked_example('Ex9', [gpu-gpu04, case-case19], 'GPU thickness', fail).
% MSI VENTUS 3X OC (GeForce RTX 4070 Ti SUPER) + Cooler Master MasterBox Q300L
worked_example('Ex9', [gpu-gpu04, case-case15], 'GPU thickness', ok).
% MSI VENTUS 3X OC (GeForce RTX 4070 SUPER) + Fractal Design Node 304
worked_example('Ex9', [gpu-gpu01, case-case19], 'GPU length', warning).
% MSI VENTUS 3X OC (GeForce RTX 4070 Ti SUPER) + Fractal Design Node 304
worked_example('Ex9', [gpu-gpu04, case-case19], 'GPU length', warning).

% ---------- Running the tests (same output as evaluate.py) ----------

run_all_tests :-
    findall(t(P, B, C, E), worked_example(P, B, C, E), Tests),
    run_cases(Tests, 1, Got, Base),
    length(Tests, N),
    findall(x, (member(G-E, Got), G == E), Ps), length(Ps, Passed),
    format("~n~w/~w passed~n", [Passed, N]),
    report('Knowledge graph', Got),
    report('Socket-only baseline', Base).

run_cases([], _, [], []).
run_cases([t(P, B, C, E)|Ts], I, [G-E|Gs], [Bl-E|Bls]) :-
    test_result(B, C, G, Why),
    baseline(B, Bl),
    ( G == E -> Mark = 'PASS' ; Mark = 'FAIL' ),
    format("~t~w~2+ ~w~t~15+ ~w~t~16+ expected ~w~t~18+ got ~w~t~13+ ~w  ~w~n",
           [I, P, C, E, G, Mark, Why]),
    I1 is I + 1,
    run_cases(Ts, I1, Gs, Bls).

%   The first result of the check under test, or missing.
test_result(Build, Check, Status, Why) :-
    (   build_check(Build, Check, S, W)
    ->  Status = S, Why = W
    ;   Status = missing, Why = ''
    ).

%   Accuracy, and precision and recall of the "fail" answers.
report(Title, Pairs) :-
    length(Pairs, N),
    findall(x, member(fail-fail, Pairs), L1), length(L1, TP),
    findall(x, member(fail-_, Pairs), L2), length(L2, Pred),
    findall(x, member(_-fail, Pairs), L3), length(L3, Real),
    findall(x, (member(G-E, Pairs), G == E), L4), length(L4, Correct),
    Acc is 100 * Correct / N,
    ( Pred > 0 -> Prec is 100 * TP / Pred ; Prec = 0 ),
    ( Real > 0 -> Rec is 100 * TP / Real ; Rec = 0 ),
    format("~w: accuracy ~0f%, fail precision ~0f%, recall ~0f%~n", [Title, Acc, Prec, Rec]).
