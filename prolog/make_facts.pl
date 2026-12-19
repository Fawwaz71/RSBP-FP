/*  make_facts.pl -- turn the CSV files in ../data into Prolog facts.

    Run it from this folder with:    swipl make_facts.pl

    It writes two files:
      facts.pl             the facts only (loaded by main.pl)
      pc_checker_swish.pl  facts.pl + rules.pl + tests.pl in one program,
                           to open or paste in SWISH

    The CSV files use ';' between columns and '|' between the values of a
    list inside one cell (for example "AM4|AM5").
*/

:- use_module(library(csv)).
:- use_module(library(apply)).
:- use_module(library(lists)).

:- initialization(main, main).

%   column(File, Column, How)
%   How = part(P)  : P(Id, Name)              the part itself
%         prop(P)  : P(Id, Value)             a number or a text
%         link(P)  : P(Id, Value) per value   a value the part shares with other parts

column(cpu, name,       part(cpu)).
column(cpu, tdp,        prop(tdp)).
column(cpu, socket,     link(uses_socket)).
column(cpu, generation, link(of_generation)).

column(motherboard, name,        part(motherboard)).
column(motherboard, memorySlots, prop(memory_slots)).
column(motherboard, maxMemory,   prop(max_memory)).
column(motherboard, socket,      link(has_socket)).
column(motherboard, chipset,     link(has_chipset)).
column(motherboard, memoryType,  link(supports_memory)).
column(motherboard, formFactor,  link(has_form_factor)).

column(ram, name,       part(ram)).
column(ram, speed,      prop(speed)).
column(ram, sticks,     prop(sticks)).
column(ram, stickSize,  prop(stick_size)).
column(ram, memoryType, link(is_type)).

column(gpu, name,                part(gpu)).
column(gpu, chipset,             prop(gpu_chipset)).
column(gpu, length,              prop(gpu_length)).
column(gpu, thickness,           prop(gpu_thickness)).
column(gpu, power,               prop(gpu_power)).
column(gpu, requiredSystemPower, prop(required_system_power)).
column(gpu, sockets6pin,         prop(sockets_6pin)).
column(gpu, sockets8pin,         prop(sockets_8pin)).
column(gpu, sockets16pin,        prop(sockets_16pin)).
column(gpu, min16pinWatts,       prop(min_16pin_watts)).
column(gpu, adapter8pin,         prop(adapter_8pin)).

column(psu, name,          part(psu)).
column(psu, wattage,       prop(wattage)).
column(psu, length,        prop(psu_length)).
column(psu, plugs6pin,     prop(plugs_6pin)).
column(psu, plugs8pin,     prop(plugs_8pin)).
column(psu, plugs16pin,    prop(plugs_16pin)).
column(psu, watts16pin,    prop(watts_16pin)).
column(psu, psuFormFactor, link(has_psu_form_factor)).

column(case, name,                part(case)).
column(case, type,                prop(case_type)).
column(case, maxGpuLength,        prop(max_gpu_length)).
column(case, maxGpuThickness,     prop(max_gpu_thickness)).
column(case, maxCoolerHeight,     prop(max_cooler_height)).
column(case, maxPsuLength,        prop(max_psu_length)).
column(case, maxGpuLengthRemoved, prop(max_gpu_length_removed)).
column(case, gpuRemovablePart,    prop(gpu_removable_part)).
column(case, maxPsuLengthRemoved, prop(max_psu_length_removed)).
column(case, psuRemovablePart,    prop(psu_removable_part)).
column(case, formFactors,         link(fits_form_factor)).
column(case, psuFormFactors,      link(fits_psu)).
column(case, radiatorSizes,       link(fits_radiator)).

column(ssd, name,      part(ssd)).
column(ssd, capacity,  prop(capacity)).
column(ssd, interface, link(uses_interface)).
column(ssd, size,      link(has_size)).

column(cooler, name,         part(cooler)).
column(cooler, type,         prop(cooler_type)).
column(cooler, height,       prop(cooler_height)).
column(cooler, sockets,      link(supports_socket)).
column(cooler, radiatorSize, link(has_radiator)).

part_file(cpu,         'CPU').
part_file(motherboard, 'Motherboard').
part_file(ram,         'RAM').
part_file(gpu,         'GPU').
part_file(psu,         'PSU').
part_file(case,        'Case').
part_file(ssd,         'SSD').
part_file(cooler,      'Cooler').

:- prolog_load_context(directory, Dir), asserta(here(Dir)).

main :-
    here(Dir),
    directory_file_path(Dir, 'facts.pl', FactsFile),
    setup_call_cleanup(open(FactsFile, write, Out, [encoding(utf8)]),
                       write_facts(Out),
                       close(Out)),
    format("Wrote ~w~n", [FactsFile]),
    bundle(Dir).

write_facts(Out) :-
    format(Out, "% facts.pl -- made by make_facts.pl from the CSV files in ../data.~n", []),
    format(Out, "% Do not edit by hand: change the CSV files and run  swipl make_facts.pl  again.~n", []),
    forall(part_file(File, Title), write_part(Out, File, Title)),
    write_chipset_support(Out),
    write_m2_slots(Out).

%   One section per CSV file. Inside it, all facts of one predicate are
%   written together, in the order of the column/3 table.
write_part(Out, File, Title) :-
    rows(File, Rows),
    format(Out, "~n% ---------- ~w (data/~w.csv) ----------~n", [Title, File]),
    forall(column(File, Column, How),
           ( findall(Fact, (member(Row, Rows), row_fact(Row, Column, How, Fact)), Facts),
             write_group(Out, Facts) )).

row_fact(Row, Column, How, Fact) :-
    get_dict(id, Row, Id),
    get_dict(Column, Row, Text),
    Text \== '',
    cell_fact(How, Id, Text, Fact).

cell_fact(part(P), Id, Text, Fact) :- Fact =.. [P, Id, Text].
cell_fact(prop(P), Id, Text, Fact) :- number_or_text(Text, V), Fact =.. [P, Id, V].
cell_fact(link(P), Id, Text, Fact) :- list_value(Text, V), Fact =.. [P, Id, V].

write_chipset_support(Out) :-
    rows(chipset_support, Rows),
    format(Out, "~n% ---------- Chipset support (data/chipset_support.csv) ----------~n", []),
    format(Out, "% supports(Chipset, CpuGeneration, NeedsBiosUpdate)~n", []),
    findall(supports(C, G, B),
            ( member(R, Rows), get_dict(chipset, R, C), get_dict(generation, R, G),
              get_dict(needsBiosUpdate, R, B0), downcase_atom(B0, B) ),
            Facts),
    write_group(Out, Facts).

write_m2_slots(Out) :-
    rows(m2_slots, Rows),
    format(Out, "~n% ---------- M.2 slots (data/m2_slots.csv) ----------~n", []),
    format(Out, "% A slot is named slot(Motherboard, SlotName).~n", []),
    findall(has_m2_slot(Mb, slot(Mb, N)),
            ( member(R, Rows), get_dict(motherboardId, R, Mb), get_dict(name, R, N) ), F1),
    findall(accepts_interface(slot(Mb, N), I),
            ( member(R, Rows), get_dict(motherboardId, R, Mb), get_dict(name, R, N),
              get_dict(interfaces, R, T), list_value(T, I) ), F2),
    findall(accepts_size(slot(Mb, N), S),
            ( member(R, Rows), get_dict(motherboardId, R, Mb), get_dict(name, R, N),
              get_dict(sizes, R, T), list_value(T, S) ), F3),
    write_group(Out, F1), write_group(Out, F2), write_group(Out, F3).

write_group(_, []) :- !.
write_group(Out, Facts) :-
    nl(Out),
    forall(member(F, Facts),
           ( write_term(Out, F, [quoted(true), spacing(next_argument)]),
             format(Out, ".~n", []) )).

%   rows(+File, -Rows): the rows of data/File.csv as dicts, keyed by the header.
rows(File, Rows) :-
    here(Dir),
    format(atom(Rel), '../data/~w.csv', [File]),
    directory_file_path(Dir, Rel, Path),
    csv_read_file(Path, [Header|Lines],
                  [separator(0';), convert(false), strip(true), match_arity(false)]),
    Header =.. [_|Keys0],
    maplist(clean, Keys0, Keys),
    maplist(row_dict(Keys), Lines, Rows).

row_dict(Keys, Line, Dict) :-
    Line =.. [_|Values0],
    maplist(clean, Values0, Values),
    pairs_keys_values(Pairs, Keys, Values),
    dict_pairs(Dict, row, Pairs).

clean(V0, V) :-                 % strip spaces and a Windows line end at both ends
    atom_string(V0, S0),
    split_string(S0, "", " \t\r\n", [S]),
    atom_string(V, S).

number_or_text(Text, V) :- ( atom_number(Text, N) -> V = N ; V = Text ).

%   list_value(+Text, -Value): each value of a "a|b|c" cell, on backtracking.
list_value(Text, V) :-
    split_string(Text, "|", " ", Parts),
    member(P, Parts),
    P \== "",
    atom_string(V, P).

%   bundle(+Dir): facts.pl + rules.pl + tests.pl as one program for SWISH.
bundle(Dir) :-
    directory_file_path(Dir, 'pc_checker_swish.pl', Target),
    setup_call_cleanup(
        open(Target, write, Out, [encoding(utf8)]),
        ( format(Out, "% pc_checker_swish.pl -- facts.pl + rules.pl + tests.pl in one program for SWISH.~n", []),
          format(Out, "% Made by make_facts.pl. Try the query:  run_all_tests.~n~n", []),
          forall(member(F, ['facts.pl', 'rules.pl', 'tests.pl']),
                 ( directory_file_path(Dir, F, P),
                   read_file_to_string(P, S, [encoding(utf8)]),
                   format(Out, "~s~n", [S]) )) ),
        close(Out)),
    format("Wrote ~w~n", [Target]).
