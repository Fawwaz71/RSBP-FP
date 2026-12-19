/*  rules.pl -- the 17 compatibility checks of the PC build checker.

    A build is a list of Type-Part pairs. RAM and SSD take a list of parts:
        [cpu-cpu13, motherboard-mb07, ram-[ram01], ssd-[ssd01, ssd02],
         gpu-gpu01, psu-psu20, case-case01, cooler-cool03]
    Leave out the parts you have not chosen.

    Main queries:
        build_check(Build, Check, Status, Reason)  one answer per check
        check_build(Build, Results)                all checks as a list
        build_verdict(Build, Verdict)              the worst status
        replacement(Build, Type, Old, New, Verdict) one-part swaps with no fail

    Status is ok, warning, unknown (a value is missing from the data) or fail.
*/

% ---------- Reading a build ----------

part(Build, Type, Part) :- memberchk(Type-Part, Build).

parts(Build, Type, Parts) :- ( memberchk(Type-Ps, Build) -> Parts = Ps ; Parts = [] ).

% ---------- The checks of a build, in a fixed order ----------

build_check(B, 'CPU socket', S, R) :-
    part(B, cpu, Cpu), part(B, motherboard, Mb), cpu_socket(Cpu, Mb, S, R).
build_check(B, 'BIOS support', S, R) :-
    part(B, cpu, Cpu), part(B, motherboard, Mb), bios_support(Cpu, Mb, S, R).
build_check(B, 'Memory type', S, R) :-
    part(B, motherboard, Mb), parts(B, ram, Rams), member(Ram, Rams), memory_type(Ram, Mb, S, R).
build_check(B, 'RAM slots', S, R) :-
    part(B, motherboard, Mb), parts(B, ram, Rams), Rams \== [], ram_slots(Rams, Mb, S, R).
build_check(B, 'RAM capacity', S, R) :-
    part(B, motherboard, Mb), parts(B, ram, Rams), Rams \== [], ram_capacity(Rams, Mb, S, R).
build_check(B, 'RAM kits', warning, 'separate kits are not validated to run together') :-
    part(B, motherboard, _), parts(B, ram, Rams), length(Rams, N), N > 1.
build_check(B, 'Motherboard size', S, R) :-
    part(B, case, Case), part(B, motherboard, Mb), motherboard_size(Mb, Case, S, R).
build_check(B, 'PSU size', S, R) :-
    part(B, case, Case), part(B, psu, Psu), psu_size(Psu, Case, S, R).
build_check(B, 'PSU length', S, R) :-
    part(B, case, Case), part(B, psu, Psu), psu_length_check(Psu, Case, S, R).
build_check(B, 'GPU length', S, R) :-
    part(B, case, Case), part(B, gpu, Gpu), gpu_length_check(Gpu, Case, S, R).
build_check(B, 'GPU thickness', S, R) :-
    part(B, case, Case), part(B, gpu, Gpu), gpu_thickness_check(Gpu, Case, S, R).
build_check(B, 'Cooler socket', S, R) :-
    part(B, cooler, Cooler), part(B, cpu, Cpu), cooler_socket(Cpu, Cooler, S, R).
build_check(B, 'Radiator', S, R) :-
    part(B, cooler, Cooler), part(B, case, Case), cooler_type(Cooler, liquid),
    radiator(Cooler, Case, S, R).
build_check(B, 'Cooler height', S, R) :-
    part(B, cooler, Cooler), part(B, case, Case), \+ cooler_type(Cooler, liquid),
    cooler_height_check(Cooler, Case, S, R).
build_check(B, 'Power', S, R) :-
    part(B, cpu, Cpu), part(B, gpu, Gpu), part(B, psu, Psu), power(Cpu, Gpu, Psu, S, R).
build_check(B, 'GPU plugs', S, R) :-
    part(B, gpu, Gpu), part(B, psu, Psu), gpu_plugs(Gpu, Psu, S, R).
build_check(B, 'M.2 slots', S, R) :-
    part(B, motherboard, Mb), parts(B, ssd, Ssds), Ssds \== [], m2_slots(Mb, Ssds, S, R).

check_build(Build, Results) :-
    findall(result(C, S, R), build_check(Build, C, S, R), Results).

%   The worst status wins: fail > unknown > warning > ok.
build_verdict(Build, Verdict) :-
    findall(S, build_check(Build, _, S, _), Ss),
    worst(Ss, ok, Verdict).

worst([], V, V).
worst([S|Ss], V0, V) :- rank(S, R), rank(V0, R0), ( R > R0 -> worst(Ss, S, V) ; worst(Ss, V0, V) ).

rank(ok, 0).
rank(warning, 1).
rank(unknown, 2).
rank(fail, 3).

%   The socket-only baseline: fail only when the CPU and motherboard sockets differ.
baseline(Build, fail) :-
    part(Build, cpu, Cpu), part(Build, motherboard, Mb),
    \+ ( uses_socket(Cpu, S), has_socket(Mb, S) ), !.
baseline(_, ok).

% ---------- Checks on shared values (the two parts must share one value) ----------

cpu_socket(Cpu, Mb, S, R) :-
    findall(X, uses_socket(Cpu, X), Xs), findall(Y, has_socket(Mb, Y), Ys),
    shared(Xs, Ys, S, R).

memory_type(Ram, Mb, S, R) :-
    findall(X, is_type(Ram, X), Xs), findall(Y, supports_memory(Mb, Y), Ys),
    shared(Xs, Ys, S, R).

motherboard_size(Mb, Case, S, R) :-
    findall(X, has_form_factor(Mb, X), Xs), findall(Y, fits_form_factor(Case, Y), Ys),
    shared(Xs, Ys, S, R).

psu_size(Psu, Case, S, R) :-
    findall(X, has_psu_form_factor(Psu, X), Xs), findall(Y, fits_psu(Case, Y), Ys),
    shared(Xs, Ys, S, R).

cooler_socket(Cpu, Cooler, S, R) :-
    findall(X, uses_socket(Cpu, X), Xs), findall(Y, supports_socket(Cooler, Y), Ys),
    shared(Xs, Ys, S, R).

radiator(Cooler, Case, S, R) :-
    findall(X, has_radiator(Cooler, X), Xs0), sort(Xs0, Xs),
    findall(Y, fits_radiator(Case, Y), Ys),
    (   Xs \== [], Ys == []
    ->  S = fail, names(Xs, N), format(atom(R), '~w mm radiator; the case holds no radiator', [N])
    ;   shared(Xs, Ys, S, R)
    ).

shared(Xs0, Ys0, S, R) :-
    sort(Xs0, Xs), sort(Ys0, Ys),
    (   ( Xs == [] ; Ys == [] )
    ->  S = unknown, R = 'value not collected yet'
    ;   names(Xs, NX), names(Ys, NY),
        (   member(Z, Xs), memberchk(Z, Ys)
        ->  S = ok,   format(atom(R), '~w matches ~w', [NX, NY])
        ;   S = fail, format(atom(R), '~w does not fit ~w', [NX, NY])
        )
    ).

% ---------- BIOS support (chipset -> CPU generation) ----------

bios_support(Cpu, Mb, S, R) :-
    findall(C, has_chipset(Mb, C), Cs0), sort(Cs0, Cs),
    findall(G, of_generation(Cpu, G), Gs0), sort(Gs0, Gs),
    (   member(C, Cs), member(G, Gs), supports(C, G, Bios)
    ->  (   Bios == true
        ->  S = warning, R = 'may need a BIOS update'
        ;   S = ok, R = supported
        )
    ;   member(C, Cs), supports(C, _, _), Gs \== []
    ->  S = fail, names(Cs, NC), names(Gs, NG),
        format(atom(R), '~w does not support ~w', [NC, NG])
    ;   S = unknown, R = 'chipset support not collected yet'
    ).

% ---------- RAM ----------

ram_slots(Rams, Mb, S, R) :-
    findall(N, (member(Ram, Rams), sticks(Ram, N0), N is truncate(N0)), Ns),
    sum_list(Ns, Used),
    board_limit(Used, sticks, memory_slots, Mb, S, R).

ram_capacity(Rams, Mb, S, R) :-
    findall(G, (member(Ram, Rams), sticks(Ram, N), stick_size(Ram, Z), G is truncate(N * Z)), Gs),
    sum_list(Gs, Used),
    board_limit(Used, 'GB', max_memory, Mb, S, R).

board_limit(Used, Unit, Limit, Mb, S, R) :-
    value(Limit, Mb, M),
    (   M == none
    ->  S = unknown, R = 'board limit missing'
    ;   ( Used =< M -> S = ok ; S = fail ),
        num_text(M, MT),
        format(atom(R), '~w ~w, board takes ~w', [Used, Unit, MT])
    ).

% ---------- Sizes inside the case ----------

psu_length_check(Psu, Case, S, R) :-
    value(psu_length, Psu, V), value(max_psu_length, Case, Max),
    value(max_psu_length_removed, Case, Removed), value(psu_removable_part, Case, What),
    size_limit(V, Max, Removed, What, S, R).

gpu_length_check(Gpu, Case, S, R) :-
    value(gpu_length, Gpu, V), value(max_gpu_length, Case, Max),
    value(max_gpu_length_removed, Case, Removed), value(gpu_removable_part, Case, What),
    size_limit(V, Max, Removed, What, S, R).

gpu_thickness_check(Gpu, Case, S, R) :-
    value(gpu_thickness, Gpu, V), value(max_gpu_thickness, Case, Max),
    size_limit(V, Max, none, none, S, R).

cooler_height_check(Cooler, Case, S, R) :-
    value(cooler_height, Cooler, V), value(max_cooler_height, Case, Max),
    size_limit(V, Max, none, none, S, R).

%   size_limit(+Value, +Max, +MaxAfterRemoving, +RemovedPart, -Status, -Reason)
%   A missing value is the atom none.
size_limit(V, Max, Removed, What, S, R) :-
    (   V \== none, Max \== none, V =< Max
    ->  S = ok, num_text(V, VT), num_text(Max, MT),
        format(atom(R), '~w mm within ~w mm', [VT, MT])
    ;   V \== none, Removed \== none, V =< Removed
    ->  S = warning, format(atom(R), 'fits only after removing ~w', [What])
    ;   ( V == none ; Max == none, Removed == none )
    ->  S = unknown, R = 'size not collected yet'
    ;   (   Max == none -> Top = Removed
        ;   Removed == none -> Top = Max
        ;   Top is max(Max, Removed)
        ),
        S = fail, num_text(V, VT), num_text(Top, TT),
        format(atom(R), '~w mm exceeds ~w mm', [VT, TT])
    ).

% ---------- Power (two levels) ----------

power(Cpu, Gpu, Psu, S, R) :-
    value(tdp, Cpu, T), value(gpu_power, Gpu, G),
    value(required_system_power, Gpu, Need), value(wattage, Psu, Have),
    (   memberchk(none, [T, G, Need, Have])
    ->  S = unknown, R = 'power figures not collected yet'
    ;   Sum is T + G,
        (   Have < Sum  -> S = fail
        ;   Have < Need -> S = warning
        ;   S = ok
        ),
        num_text(Have, HT), num_text(Sum, ST), num_text(Need, NT),
        format(atom(R), 'PSU ~w W; CPU + GPU ~w W; GPU maker asks ~w W', [HT, ST, NT])
    ).

% ---------- GPU power plugs ----------

gpu_plugs(Gpu, Psu, S, R) :-
    value(sockets_6pin, Gpu, S6), value(sockets_8pin, Gpu, S8), value(sockets_16pin, Gpu, S16),
    value(plugs_6pin, Psu, P6), value(plugs_8pin, Psu, P8), value(plugs_16pin, Psu, P16),
    (   positive(S16)
    ->  plugs_16pin_card(Gpu, Psu, P8, P16, S, R)
    ;   memberchk(none, [S6, S8, P6, P8])
    ->  S = unknown, R = 'plug data not collected yet'
    ;   ( P8 >= S8, P8 - S8 + P6 >= S6 -> S = ok ; S = fail ),
        num_text(S8, A), num_text(S6, B), num_text(P8, C), num_text(P6, D),
        format(atom(R), 'card needs ~wx8-pin and ~wx6-pin, PSU has ~w and ~w', [A, B, C, D])
    ).

%   A card with a 16-pin socket: a straight 16-pin cable, or the 8-pin adapter.
plugs_16pin_card(Gpu, Psu, P8, P16, S, R) :-
    value(min_16pin_watts, Gpu, Need), value(adapter_8pin, Gpu, Adapter),
    value(watts_16pin, Psu, W0),
    ( positive(W0) -> Watts = W0 ; Watts = 0 ),
    num_text(Watts, WT), num_text(Need, NT),
    (   positive(P16), positive(Need), Watts >= Need
    ->  S = ok, format(atom(R), 'straight: 16-pin cable gives ~w W, card needs ~w W', [WT, NT])
    ;   ( P8 == none ; Adapter == none )
    ->  S = unknown, R = 'plug data not collected yet'
    ;   (   positive(P16)
        ->  format(atom(Cable), '16-pin cable gives ~w W, card needs ~w W; ', [WT, NT])
        ;   Cable = 'no 16-pin plug; '
        ),
        num_text(Adapter, AT), num_text(P8, PT),
        (   P8 >= Adapter
        ->  S = ok, format(atom(R), '~wOK through the adapter: needs ~w 8-pin plugs, PSU has ~w', [Cable, AT, PT])
        ;   S = fail, format(atom(R), '~wthe adapter needs ~w 8-pin plugs, the PSU has ~w', [Cable, AT, PT])
        )
    ).

positive(X) :- X \== none, X > 0.

% ---------- M.2 slots: every SSD gets its own slot ----------

m2_slots(Mb, Ssds, S, R) :-
    findall(Slot, has_m2_slot(Mb, Slot), Slots0), sort(Slots0, Slots),
    (   Slots == []
    ->  S = fail, R = 'the motherboard has no M.2 slot'
    ;   assign(Ssds, Slots, Pairs)
    ->  S = ok,
        findall(T, ( member(D-slot(_, SlotName), Pairs), ssd(D, DName),
                     format(atom(T), '~w in ~w', [DName, SlotName]) ), Ts),
        atomic_list_concat(Ts, '; ', R)
    ;   member(D, Ssds), \+ ( member(Slot, Slots), fits_slot(D, Slot) )
    ->  S = fail, ssd(D, DName),
        findall(I, uses_interface(D, I), Is), names(Is, NI),
        findall(Z, has_size(D, Z), Zs), names(Zs, NZ),
        format(atom(R), 'no M.2 slot on this board takes ~w (~w, ~w)', [DName, NI, NZ])
    ;   S = fail, R = 'the SSDs cannot each get their own M.2 slot'
    ).

%   assign(+Ssds, +Slots, -Pairs): pick a different slot for each SSD.
%   When an SSD fits no remaining slot, Prolog backtracks and tries another slot.
assign([], _, []).
assign([D|Ds], Slots, [D-Slot|Pairs]) :-
    select(Slot, Slots, Rest),
    fits_slot(D, Slot),
    assign(Ds, Rest, Pairs).

fits_slot(D, Slot) :-
    uses_interface(D, I), accepts_interface(Slot, I), !,
    has_size(D, Z), accepts_size(Slot, Z), !.

% ---------- Helpers ----------

%   value(+Property, +Part, -Value): the value, or none when the data has no value.
value(P, Id, V) :- ( property(P, Id, X) -> V = X ; V = none ).

property(tdp, Id, V)                    :- tdp(Id, V).
property(memory_slots, Id, V)           :- memory_slots(Id, V).
property(max_memory, Id, V)             :- max_memory(Id, V).
property(gpu_length, Id, V)             :- gpu_length(Id, V).
property(gpu_thickness, Id, V)          :- gpu_thickness(Id, V).
property(gpu_power, Id, V)              :- gpu_power(Id, V).
property(required_system_power, Id, V)  :- required_system_power(Id, V).
property(sockets_6pin, Id, V)           :- sockets_6pin(Id, V).
property(sockets_8pin, Id, V)           :- sockets_8pin(Id, V).
property(sockets_16pin, Id, V)          :- sockets_16pin(Id, V).
property(min_16pin_watts, Id, V)        :- min_16pin_watts(Id, V).
property(adapter_8pin, Id, V)           :- adapter_8pin(Id, V).
property(wattage, Id, V)                :- wattage(Id, V).
property(psu_length, Id, V)             :- psu_length(Id, V).
property(plugs_6pin, Id, V)             :- plugs_6pin(Id, V).
property(plugs_8pin, Id, V)             :- plugs_8pin(Id, V).
property(plugs_16pin, Id, V)            :- plugs_16pin(Id, V).
property(watts_16pin, Id, V)            :- watts_16pin(Id, V).
property(max_gpu_length, Id, V)         :- max_gpu_length(Id, V).
property(max_gpu_thickness, Id, V)      :- max_gpu_thickness(Id, V).
property(max_cooler_height, Id, V)      :- max_cooler_height(Id, V).
property(max_psu_length, Id, V)         :- max_psu_length(Id, V).
property(max_gpu_length_removed, Id, V) :- max_gpu_length_removed(Id, V).
property(gpu_removable_part, Id, V)     :- gpu_removable_part(Id, V).
property(max_psu_length_removed, Id, V) :- max_psu_length_removed(Id, V).
property(psu_removable_part, Id, V)     :- psu_removable_part(Id, V).
property(cooler_height, Id, V)          :- cooler_height(Id, V).

%   names(+Values, -Text): the values sorted and joined with ", ".
names(Values, Text) :- sort(Values, Sorted), atomic_list_concat(Sorted, ', ', Text).

%   num_text(+Number, -Text): 65 -> '65', 65.0 -> '65', 142.24 -> '142.24'.
num_text(N, T) :-
    (   N == none -> T = none
    ;   integer(N) -> format(atom(T), '~d', [N])
    ;   N =:= truncate(N) -> I is truncate(N), format(atom(T), '~d', [I])
    ;   format(atom(T), '~w', [N])
    ).

% ---------- For the Streamlit app: part names, replacements, links ----------

%   part_label(Type, Part, Label): every part with the name shown in the app.
part_label(cpu, P, N)         :- cpu(P, N).
part_label(motherboard, P, N) :- motherboard(P, N).
part_label(gpu, P, L)         :- gpu(P, N), ( gpu_chipset(P, C) -> format(atom(L), '~w (~w)', [N, C]) ; L = N ).
part_label(psu, P, N)         :- psu(P, N).
part_label(case, P, N)        :- case(P, N).
part_label(cooler, P, N)      :- cooler(P, N).
part_label(ram, P, N)         :- ram(P, N).
part_label(ssd, P, N)         :- ssd(P, N).

%   replacement(+Build, -Type, -Old, -New, -Verdict): swapping the one part Old
%   for New leaves no failed and no unknown check (Verdict is ok or warning).
replacement(Build, Type, Old, New, Verdict) :-
    member(Type, [cpu, motherboard, gpu, psu, case, cooler, ram, ssd]),
    swap(Build, Type, Old, New, Trial),
    build_verdict(Trial, Verdict),
    ( Verdict == ok ; Verdict == warning ).

swap(Build, Type, Old, New, [Type-New|Rest]) :-          % CPU, motherboard, ...
    \+ list_type(Type),
    select(Type-Old, Build, Rest),
    part_label(Type, New, _), New \== Old.
swap(Build, Type, Old, New, [Type-Parts|Rest]) :-        % one RAM kit or one SSD
    list_type(Type),
    select(Type-Parts0, Build, Rest),
    nth0(I, Parts0, Old),
    part_label(Type, New, _), New \== Old,
    replace_at(I, Parts0, New, Parts).

list_type(ram).
list_type(ssd).

replace_at(0, [_|T], X, [X|T]) :- !.
replace_at(I, [H|T], X, [H|T2]) :- I1 is I - 1, replace_at(I1, T, X, T2).

%   link(Node, Relation, Target): every relationship fact, read as an arrow.
link(P, uses_socket, V)         :- uses_socket(P, V).
link(P, of_generation, V)       :- of_generation(P, V).
link(P, has_socket, V)          :- has_socket(P, V).
link(P, has_chipset, V)         :- has_chipset(P, V).
link(P, supports_memory, V)     :- supports_memory(P, V).
link(P, has_form_factor, V)     :- has_form_factor(P, V).
link(P, is_type, V)             :- is_type(P, V).
link(P, has_psu_form_factor, V) :- has_psu_form_factor(P, V).
link(P, fits_form_factor, V)    :- fits_form_factor(P, V).
link(P, fits_psu, V)            :- fits_psu(P, V).
link(P, fits_radiator, V)       :- fits_radiator(P, V).
link(P, uses_interface, V)      :- uses_interface(P, V).
link(P, has_size, V)            :- has_size(P, V).
link(P, supports_socket, V)     :- supports_socket(P, V).
link(P, has_radiator, V)        :- has_radiator(P, V).
link(P, supports, V)            :- supports(P, V, _).
link(P, has_m2_slot, V)         :- has_m2_slot(P, V).
link(P, accepts_interface, V)   :- accepts_interface(P, V).
link(P, accepts_size, V)        :- accepts_size(P, V).

%   graph_edges(+Build, -Edges): [From, Relation, To] for the chosen parts,
%   their chipset and their M.2 slots, with the names shown in the app.
graph_edges(Build, Edges) :-
    findall(P, ( member(_-X, Build), ( is_list(X) -> member(P, X) ; P = X ) ), Parts0),
    list_to_set(Parts0, Parts),
    findall(N, ( member(P, Parts), ( has_chipset(P, N) ; has_m2_slot(P, N) ) ), Extra0),
    sort(Extra0, Extra),
    append(Parts, Extra, Nodes),
    findall([FL, Rel, TL],
            ( member(A, Nodes), link(A, Rel, B), node_label(A, FL), node_label(B, TL) ),
            Edges).

node_label(X, L) :- part_label(_, X, L), !.
node_label(slot(_, N), N) :- !.
node_label(X, X).
