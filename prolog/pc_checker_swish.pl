% pc_checker_swish.pl -- facts.pl + rules.pl + tests.pl in one program for SWISH.
% Made by make_facts.pl. Try the query:  run_all_tests.

% facts.pl -- made by make_facts.pl from the CSV files in ../data.
% Do not edit by hand: change the CSV files and run  swipl make_facts.pl  again.

% ---------- CPU (data/cpu.csv) ----------

cpu(cpu01, 'AMD Ryzen 3 1200 (14nm)').
cpu(cpu02, 'AMD Ryzen 5 1600 (14nm)').
cpu(cpu03, 'AMD Ryzen 7 1800X').
cpu(cpu04, 'AMD Ryzen 5 2600').
cpu(cpu05, 'AMD Ryzen 5 2600X').
cpu(cpu06, 'AMD Ryzen 7 2700X').
cpu(cpu07, 'AMD Ryzen 3 3100').
cpu(cpu08, 'AMD Ryzen 5 3600X').
cpu(cpu09, 'AMD Ryzen 9 3950X').
cpu(cpu10, 'AMD Ryzen 5 5500').
cpu(cpu11, 'AMD Ryzen 5 5600').
cpu(cpu12, 'AMD Ryzen 9 5950X').
cpu(cpu13, 'AMD Ryzen 5 7600').
cpu(cpu14, 'AMD Ryzen 7 7800X3D').
cpu(cpu15, 'AMD Ryzen 9 7950X').
cpu(cpu16, 'AMD Ryzen 5 9600').
cpu(cpu17, 'AMD Ryzen 7 9700X').
cpu(cpu18, 'AMD Ryzen 9 9950X').
cpu(cpu19, 'Intel Core i3-12100T').
cpu(cpu20, 'Intel Core i5-12400F').
cpu(cpu21, 'Intel Core i9-12900KS').
cpu(cpu22, 'Intel Core i3-13100T').
cpu(cpu23, 'Intel Core i5-13400F').
cpu(cpu24, 'Intel Core i9-13900KS').
cpu(cpu25, 'Intel Core i5-14500T').
cpu(cpu26, 'Intel Core i5-14400F').
cpu(cpu27, 'Intel Core i9-14900KS').
cpu(cpu28, 'Intel Core Ultra 5 225').
cpu(cpu29, 'Intel Core Ultra 5 245K').
cpu(cpu30, 'Intel Core Ultra 9 285K').

tdp(cpu01, 65).
tdp(cpu02, 65).
tdp(cpu03, 95).
tdp(cpu04, 65).
tdp(cpu05, 95).
tdp(cpu06, 105).
tdp(cpu07, 65).
tdp(cpu08, 95).
tdp(cpu09, 105).
tdp(cpu10, 65).
tdp(cpu11, 65).
tdp(cpu12, 105).
tdp(cpu13, 65).
tdp(cpu14, 120).
tdp(cpu15, 170).
tdp(cpu16, 65).
tdp(cpu17, 65).
tdp(cpu18, 170).
tdp(cpu19, 35).
tdp(cpu20, 65).
tdp(cpu21, 150).
tdp(cpu22, 35).
tdp(cpu23, 65).
tdp(cpu24, 150).
tdp(cpu25, 35).
tdp(cpu26, 65).
tdp(cpu27, 150).
tdp(cpu28, 65).
tdp(cpu29, 125).
tdp(cpu30, 125).

uses_socket(cpu01, 'AM4').
uses_socket(cpu02, 'AM4').
uses_socket(cpu03, 'AM4').
uses_socket(cpu04, 'AM4').
uses_socket(cpu05, 'AM4').
uses_socket(cpu06, 'AM4').
uses_socket(cpu07, 'AM4').
uses_socket(cpu08, 'AM4').
uses_socket(cpu09, 'AM4').
uses_socket(cpu10, 'AM4').
uses_socket(cpu11, 'AM4').
uses_socket(cpu12, 'AM4').
uses_socket(cpu13, 'AM5').
uses_socket(cpu14, 'AM5').
uses_socket(cpu15, 'AM5').
uses_socket(cpu16, 'AM5').
uses_socket(cpu17, 'AM5').
uses_socket(cpu18, 'AM5').
uses_socket(cpu19, 'LGA1700').
uses_socket(cpu20, 'LGA1700').
uses_socket(cpu21, 'LGA1700').
uses_socket(cpu22, 'LGA1700').
uses_socket(cpu23, 'LGA1700').
uses_socket(cpu24, 'LGA1700').
uses_socket(cpu25, 'LGA1700').
uses_socket(cpu26, 'LGA1700').
uses_socket(cpu27, 'LGA1700').
uses_socket(cpu28, 'LGA1851').
uses_socket(cpu29, 'LGA1851').
uses_socket(cpu30, 'LGA1851').

of_generation(cpu01, 'Zen').
of_generation(cpu02, 'Zen').
of_generation(cpu03, 'Zen').
of_generation(cpu04, 'Zen+').
of_generation(cpu05, 'Zen+').
of_generation(cpu06, 'Zen+').
of_generation(cpu07, 'Zen 2').
of_generation(cpu08, 'Zen 2').
of_generation(cpu09, 'Zen 2').
of_generation(cpu10, 'Zen 3').
of_generation(cpu11, 'Zen 3').
of_generation(cpu12, 'Zen 3').
of_generation(cpu13, 'Zen 4').
of_generation(cpu14, 'Zen 4 X3D').
of_generation(cpu15, 'Zen 4').
of_generation(cpu16, 'Zen 5').
of_generation(cpu17, 'Zen 5').
of_generation(cpu18, 'Zen 5').
of_generation(cpu19, 'Alder Lake').
of_generation(cpu20, 'Alder Lake').
of_generation(cpu21, 'Alder Lake').
of_generation(cpu22, 'Raptor Lake').
of_generation(cpu23, 'Raptor Lake').
of_generation(cpu24, 'Raptor Lake').
of_generation(cpu25, 'Raptor Lake Refresh').
of_generation(cpu26, 'Raptor Lake Refresh').
of_generation(cpu27, 'Raptor Lake Refresh').
of_generation(cpu28, 'Arrow Lake').
of_generation(cpu29, 'Arrow Lake').
of_generation(cpu30, 'Arrow Lake').

% ---------- Motherboard (data/motherboard.csv) ----------

motherboard(mb01, 'MSI A320M-A PRO').
motherboard(mb02, 'ASRock AB350 Pro4').
motherboard(mb03, 'MSI X370 GAMING PLUS').
motherboard(mb04, 'Gigabyte B450 I AORUS PRO WIFI').
motherboard(mb05, 'MSI X470 GAMING PLUS').
motherboard(mb06, 'MSI A520M-A PRO').
motherboard(mb07, 'MSI B550M PRO-VDH WIFI').
motherboard(mb08, 'Gigabyte X570 AORUS ELITE').
motherboard(mb09, 'MSI PRO A620M-E').
motherboard(mb10, 'MSI PRO B650M-A WIFI').
motherboard(mb11, 'ASRock B650E PG RIPTIDE WIFI').
motherboard(mb12, 'MSI PRO X670-P WIFI').
motherboard(mb13, 'ASRock X670E Steel Legend').
motherboard(mb14, 'MSI MEG X670E ACE').
motherboard(mb15, 'MSI PRO B840M-B').
motherboard(mb16, 'MSI B850 GAMING PLUS WIFI').
motherboard(mb17, 'MSI MAG X870 TOMAHAWK WIFI').
motherboard(mb18, 'MSI MAG X870E TOMAHAWK WIFI').
motherboard(mb19, 'ASRock H610M-HDV/M.2').
motherboard(mb20, 'MSI PRO B660M-A DDR4').
motherboard(mb21, 'MSI MAG H670 TOMAHAWK WIFI DDR4').
motherboard(mb22, 'ASRock Q670M vPro').
motherboard(mb23, 'ASRock Z690 Phantom Gaming 4/D5').
motherboard(mb24, 'MSI PRO B760M-A WIFI DDR4').
motherboard(mb25, 'MSI PRO B760M-A WIFI').
motherboard(mb26, 'Asus PRIME H770-PLUS D4').
motherboard(mb27, 'ASRock Z790I Lightning WiFi').
motherboard(mb28, 'MSI PRO H810M-B').
motherboard(mb29, 'ASRock B860I WiFi').
motherboard(mb30, 'ASRock Z890 Pro RS').

memory_slots(mb01, 2).
memory_slots(mb02, 4).
memory_slots(mb03, 4).
memory_slots(mb04, 2).
memory_slots(mb05, 4).
memory_slots(mb06, 2).
memory_slots(mb07, 4).
memory_slots(mb08, 4).
memory_slots(mb09, 2).
memory_slots(mb10, 4).
memory_slots(mb11, 4).
memory_slots(mb12, 4).
memory_slots(mb13, 4).
memory_slots(mb14, 4).
memory_slots(mb15, 2).
memory_slots(mb16, 4).
memory_slots(mb17, 4).
memory_slots(mb18, 4).
memory_slots(mb19, 2).
memory_slots(mb20, 4).
memory_slots(mb21, 4).
memory_slots(mb22, 4).
memory_slots(mb23, 4).
memory_slots(mb24, 4).
memory_slots(mb25, 4).
memory_slots(mb26, 4).
memory_slots(mb27, 2).
memory_slots(mb28, 2).
memory_slots(mb29, 2).
memory_slots(mb30, 4).

max_memory(mb01, 64).
max_memory(mb02, 64).
max_memory(mb03, 64).
max_memory(mb04, 64).
max_memory(mb05, 128).
max_memory(mb06, 64).
max_memory(mb07, 128).
max_memory(mb08, 128).
max_memory(mb09, 96).
max_memory(mb10, 192).
max_memory(mb11, 256).
max_memory(mb12, 192).
max_memory(mb13, 256).
max_memory(mb14, 192).
max_memory(mb15, 128).
max_memory(mb16, 256).
max_memory(mb17, 256).
max_memory(mb18, 256).
max_memory(mb19, 64).
max_memory(mb20, 128).
max_memory(mb21, 128).
max_memory(mb22, 192).
max_memory(mb23, 192).
max_memory(mb24, 128).
max_memory(mb25, 192).
max_memory(mb26, 128).
max_memory(mb27, 96).
max_memory(mb28, 128).
max_memory(mb29, 128).
max_memory(mb30, 256).

has_socket(mb01, 'AM4').
has_socket(mb02, 'AM4').
has_socket(mb03, 'AM4').
has_socket(mb04, 'AM4').
has_socket(mb05, 'AM4').
has_socket(mb06, 'AM4').
has_socket(mb07, 'AM4').
has_socket(mb08, 'AM4').
has_socket(mb09, 'AM5').
has_socket(mb10, 'AM5').
has_socket(mb11, 'AM5').
has_socket(mb12, 'AM5').
has_socket(mb13, 'AM5').
has_socket(mb14, 'AM5').
has_socket(mb15, 'AM5').
has_socket(mb16, 'AM5').
has_socket(mb17, 'AM5').
has_socket(mb18, 'AM5').
has_socket(mb19, 'LGA1700').
has_socket(mb20, 'LGA1700').
has_socket(mb21, 'LGA1700').
has_socket(mb22, 'LGA1700').
has_socket(mb23, 'LGA1700').
has_socket(mb24, 'LGA1700').
has_socket(mb25, 'LGA1700').
has_socket(mb26, 'LGA1700').
has_socket(mb27, 'LGA1700').
has_socket(mb28, 'LGA1851').
has_socket(mb29, 'LGA1851').
has_socket(mb30, 'LGA1851').

has_chipset(mb01, 'A320').
has_chipset(mb02, 'B350').
has_chipset(mb03, 'X370').
has_chipset(mb04, 'B450').
has_chipset(mb05, 'X470').
has_chipset(mb06, 'A520').
has_chipset(mb07, 'B550').
has_chipset(mb08, 'X570').
has_chipset(mb09, 'A620').
has_chipset(mb10, 'B650').
has_chipset(mb11, 'B650E').
has_chipset(mb12, 'X670').
has_chipset(mb13, 'X670E').
has_chipset(mb14, 'X670E').
has_chipset(mb15, 'B840').
has_chipset(mb16, 'B850').
has_chipset(mb17, 'X870').
has_chipset(mb18, 'X870E').
has_chipset(mb19, 'H610').
has_chipset(mb20, 'B660').
has_chipset(mb21, 'H670').
has_chipset(mb22, 'Q670').
has_chipset(mb23, 'Z690').
has_chipset(mb24, 'B760').
has_chipset(mb25, 'B760').
has_chipset(mb26, 'H770').
has_chipset(mb27, 'Z790').
has_chipset(mb28, 'H810').
has_chipset(mb29, 'B860').
has_chipset(mb30, 'Z890').

supports_memory(mb01, 'DDR4').
supports_memory(mb02, 'DDR4').
supports_memory(mb03, 'DDR4').
supports_memory(mb04, 'DDR4').
supports_memory(mb05, 'DDR4').
supports_memory(mb06, 'DDR4').
supports_memory(mb07, 'DDR4').
supports_memory(mb08, 'DDR4').
supports_memory(mb09, 'DDR5').
supports_memory(mb10, 'DDR5').
supports_memory(mb11, 'DDR5').
supports_memory(mb12, 'DDR5').
supports_memory(mb13, 'DDR5').
supports_memory(mb14, 'DDR5').
supports_memory(mb15, 'DDR5').
supports_memory(mb16, 'DDR5').
supports_memory(mb17, 'DDR5').
supports_memory(mb18, 'DDR5').
supports_memory(mb19, 'DDR4').
supports_memory(mb20, 'DDR4').
supports_memory(mb21, 'DDR4').
supports_memory(mb22, 'DDR5').
supports_memory(mb23, 'DDR5').
supports_memory(mb24, 'DDR4').
supports_memory(mb25, 'DDR5').
supports_memory(mb26, 'DDR4').
supports_memory(mb27, 'DDR5').
supports_memory(mb28, 'DDR5').
supports_memory(mb29, 'DDR5').
supports_memory(mb30, 'DDR5').

has_form_factor(mb01, 'Micro ATX').
has_form_factor(mb02, 'ATX').
has_form_factor(mb03, 'ATX').
has_form_factor(mb04, 'Mini ITX').
has_form_factor(mb05, 'ATX').
has_form_factor(mb06, 'Micro ATX').
has_form_factor(mb07, 'Micro ATX').
has_form_factor(mb08, 'ATX').
has_form_factor(mb09, 'Micro ATX').
has_form_factor(mb10, 'Micro ATX').
has_form_factor(mb11, 'ATX').
has_form_factor(mb12, 'ATX').
has_form_factor(mb13, 'ATX').
has_form_factor(mb14, 'EATX').
has_form_factor(mb15, 'Micro ATX').
has_form_factor(mb16, 'ATX').
has_form_factor(mb17, 'ATX').
has_form_factor(mb18, 'ATX').
has_form_factor(mb19, 'Micro ATX').
has_form_factor(mb20, 'Micro ATX').
has_form_factor(mb21, 'ATX').
has_form_factor(mb22, 'Micro ATX').
has_form_factor(mb23, 'ATX').
has_form_factor(mb24, 'Micro ATX').
has_form_factor(mb25, 'Micro ATX').
has_form_factor(mb26, 'ATX').
has_form_factor(mb27, 'Mini ITX').
has_form_factor(mb28, 'Micro ATX').
has_form_factor(mb29, 'Mini ITX').
has_form_factor(mb30, 'ATX').

% ---------- RAM (data/ram.csv) ----------

ram(ram01, 'Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200').
ram(ram02, 'Corsair Vengeance LPX 32 GB (4 x 8 GB) DDR4-3200').
ram(ram03, 'Corsair Vengeance 32 GB (2 x 16 GB) DDR5-6000').
ram(ram04, 'Corsair Vengeance 128 GB (2 x 64 GB) DDR5-6400').
ram(ram05, 'Corsair Vengeance LPX 8 GB (1 x 8 GB) DDR4-2400').
ram(ram06, 'Corsair Vengeance 16 GB (1 x 16 GB) DDR5-5200').
ram(ram07, 'Corsair Dominator Titanium 64 GB (4 x 16 GB) DDR5-6400').
ram(ram08, 'Corsair Vengeance 48 GB (2 x 24 GB) DDR5-6000').
ram(ram09, 'Corsair Vengeance LPX 128 GB (4 x 32 GB) DDR4-3200').
ram(ram10, 'G.Skill Ripjaws V 8 GB (1 x 8 GB) DDR4-2666').
ram(ram11, 'G.Skill Trident Z 16 GB (2 x 8 GB) DDR4-3200').
ram(ram12, 'G.Skill Trident Z Royal 64 GB (4 x 16 GB) DDR4-3600').
ram(ram13, 'G.Skill Flare X5 16 GB (1 x 16 GB) DDR5-6000').
ram(ram14, 'G.Skill Trident Z5 RGB 32 GB (2 x 16 GB) DDR5-6000').
ram(ram15, 'G.Skill Trident Z5 Neo RGB 256 GB (4 x 64 GB) DDR5-6000').
ram(ram16, 'G.Skill Trident Z5 Neo RGB 96 GB (2 x 48 GB) DDR5-6000').
ram(ram17, 'TEAMGROUP Elite Plus 8 GB (1 x 8 GB) DDR4-2666').
ram(ram18, 'TEAMGROUP T-Force Vulcan Z 16 GB (2 x 8 GB) DDR4-3600').
ram(ram19, 'TEAMGROUP Elite 32 GB (4 x 8 GB) DDR4-2400').
ram(ram20, 'TEAMGROUP T-Force Delta RGB 16 GB (1 x 16 GB) DDR5-6000').
ram(ram21, 'TEAMGROUP T-Force Delta RGB 32 GB (2 x 16 GB) DDR5-6000').
ram(ram22, 'TEAMGROUP T-Create Master 64 GB (4 x 16 GB) DDR5-6000').
ram(ram23, 'Kingston FURY Beast 16 GB (1 x 16 GB) DDR4-3200').
ram(ram24, 'Kingston FURY Beast 32 GB (2 x 16 GB) DDR4-3200').
ram(ram25, 'Kingston FURY Beast 64 GB (4 x 16 GB) DDR4-3200').
ram(ram26, 'Kingston FURY Beast 32 GB (1 x 32 GB) DDR5-6000').
ram(ram27, 'Kingston FURY Beast 64 GB (2 x 32 GB) DDR5-6000').
ram(ram28, 'Kingston FURY 64 GB (4 x 16 GB) DDR5-5600').
ram(ram29, 'Kingston FURY Beast 128 GB (4 x 32 GB) DDR5-5600').
ram(ram30, 'Kingston ValueRAM 4 GB (1 x 4 GB) DDR4-3200').

speed(ram01, 3200).
speed(ram02, 3200).
speed(ram03, 6000).
speed(ram04, 6400).
speed(ram05, 2400).
speed(ram06, 5200).
speed(ram07, 6400).
speed(ram08, 6000).
speed(ram09, 3200).
speed(ram10, 2666).
speed(ram11, 3200).
speed(ram12, 3600).
speed(ram13, 6000).
speed(ram14, 6000).
speed(ram15, 6000).
speed(ram16, 6000).
speed(ram17, 2666).
speed(ram18, 3600).
speed(ram19, 2400).
speed(ram20, 6000).
speed(ram21, 6000).
speed(ram22, 6000).
speed(ram23, 3200).
speed(ram24, 3200).
speed(ram25, 3200).
speed(ram26, 6000).
speed(ram27, 6000).
speed(ram28, 5600).
speed(ram29, 5600).
speed(ram30, 3200).

sticks(ram01, 2).
sticks(ram02, 4).
sticks(ram03, 2).
sticks(ram04, 2).
sticks(ram05, 1).
sticks(ram06, 1).
sticks(ram07, 4).
sticks(ram08, 2).
sticks(ram09, 4).
sticks(ram10, 1).
sticks(ram11, 2).
sticks(ram12, 4).
sticks(ram13, 1).
sticks(ram14, 2).
sticks(ram15, 4).
sticks(ram16, 2).
sticks(ram17, 1).
sticks(ram18, 2).
sticks(ram19, 4).
sticks(ram20, 1).
sticks(ram21, 2).
sticks(ram22, 4).
sticks(ram23, 1).
sticks(ram24, 2).
sticks(ram25, 4).
sticks(ram26, 1).
sticks(ram27, 2).
sticks(ram28, 4).
sticks(ram29, 4).
sticks(ram30, 1).

stick_size(ram01, 8).
stick_size(ram02, 8).
stick_size(ram03, 16).
stick_size(ram04, 64).
stick_size(ram05, 8).
stick_size(ram06, 16).
stick_size(ram07, 16).
stick_size(ram08, 24).
stick_size(ram09, 32).
stick_size(ram10, 8).
stick_size(ram11, 8).
stick_size(ram12, 16).
stick_size(ram13, 16).
stick_size(ram14, 16).
stick_size(ram15, 64).
stick_size(ram16, 48).
stick_size(ram17, 8).
stick_size(ram18, 8).
stick_size(ram19, 8).
stick_size(ram20, 16).
stick_size(ram21, 16).
stick_size(ram22, 16).
stick_size(ram23, 16).
stick_size(ram24, 16).
stick_size(ram25, 16).
stick_size(ram26, 32).
stick_size(ram27, 32).
stick_size(ram28, 16).
stick_size(ram29, 32).
stick_size(ram30, 4).

is_type(ram01, 'DDR4').
is_type(ram02, 'DDR4').
is_type(ram03, 'DDR5').
is_type(ram04, 'DDR5').
is_type(ram05, 'DDR4').
is_type(ram06, 'DDR5').
is_type(ram07, 'DDR5').
is_type(ram08, 'DDR5').
is_type(ram09, 'DDR4').
is_type(ram10, 'DDR4').
is_type(ram11, 'DDR4').
is_type(ram12, 'DDR4').
is_type(ram13, 'DDR5').
is_type(ram14, 'DDR5').
is_type(ram15, 'DDR5').
is_type(ram16, 'DDR5').
is_type(ram17, 'DDR4').
is_type(ram18, 'DDR4').
is_type(ram19, 'DDR4').
is_type(ram20, 'DDR5').
is_type(ram21, 'DDR5').
is_type(ram22, 'DDR5').
is_type(ram23, 'DDR4').
is_type(ram24, 'DDR4').
is_type(ram25, 'DDR4').
is_type(ram26, 'DDR5').
is_type(ram27, 'DDR5').
is_type(ram28, 'DDR5').
is_type(ram29, 'DDR5').
is_type(ram30, 'DDR4').

% ---------- GPU (data/gpu.csv) ----------

gpu(gpu01, 'MSI VENTUS 3X OC').
gpu(gpu02, 'Asus DUAL EVO').
gpu(gpu03, 'Gigabyte AORUS MASTER').
gpu(gpu04, 'MSI VENTUS 3X OC').
gpu(gpu05, 'Asus TUF GAMING').
gpu(gpu06, 'Gigabyte WINDFORCE OC').
gpu(gpu07, 'NVIDIA Founders Edition').
gpu(gpu08, 'Asus TUF GAMING').
gpu(gpu09, 'MSI VENTUS 3X').
gpu(gpu10, 'XFX Mercury OC RGB V2').
gpu(gpu11, 'Sapphire PULSE').
gpu(gpu12, 'Gigabyte GAMING OC').
gpu(gpu13, 'MSI VENTUS 2X OC').
gpu(gpu14, 'Asus DUAL').
gpu(gpu15, 'Inno3D Compact').
gpu(gpu16, 'MSI VENTUS 2X OC').
gpu(gpu17, 'Gigabyte WINDFORCE OC').
gpu(gpu18, 'Palit StormX').
gpu(gpu19, 'NVIDIA Founders Edition').
gpu(gpu20, 'Asus TUF GAMING').
gpu(gpu21, 'Gigabyte AORUS MASTER').
gpu(gpu22, 'Sapphire PULSE').
gpu(gpu23, 'PowerColor Fighter').
gpu(gpu24, 'Asus DUAL OC').
gpu(gpu25, 'Sapphire PULSE').
gpu(gpu26, 'XFX Speedster QICK 319 Core').
gpu(gpu27, 'Gigabyte GAMING OC').
gpu(gpu28, 'Sapphire PULSE ITX PURE').
gpu(gpu29, 'Gigabyte EAGLE').
gpu(gpu30, 'ASRock Phantom Gaming D OC').

gpu_chipset(gpu01, 'GeForce RTX 4070 SUPER').
gpu_chipset(gpu02, 'GeForce RTX 4070 SUPER').
gpu_chipset(gpu03, 'GeForce RTX 4070 SUPER').
gpu_chipset(gpu04, 'GeForce RTX 4070 Ti SUPER').
gpu_chipset(gpu05, 'GeForce RTX 4070 Ti SUPER').
gpu_chipset(gpu06, 'GeForce RTX 4070 Ti SUPER').
gpu_chipset(gpu07, 'GeForce RTX 4080').
gpu_chipset(gpu08, 'GeForce RTX 4080').
gpu_chipset(gpu09, 'GeForce RTX 4080').
gpu_chipset(gpu10, 'Radeon RX 9070 XT').
gpu_chipset(gpu11, 'Radeon RX 9070 XT').
gpu_chipset(gpu12, 'Radeon RX 9070 XT').
gpu_chipset(gpu13, 'GeForce RTX 4060').
gpu_chipset(gpu14, 'GeForce RTX 4060').
gpu_chipset(gpu15, 'GeForce RTX 4060').
gpu_chipset(gpu16, 'GeForce RTX 3050 6GB').
gpu_chipset(gpu17, 'GeForce RTX 3050 6GB').
gpu_chipset(gpu18, 'GeForce RTX 3050 6GB').
gpu_chipset(gpu19, 'GeForce RTX 5090').
gpu_chipset(gpu20, 'GeForce RTX 5090').
gpu_chipset(gpu21, 'GeForce RTX 5090').
gpu_chipset(gpu22, 'Radeon RX 7600').
gpu_chipset(gpu23, 'Radeon RX 7600').
gpu_chipset(gpu24, 'Radeon RX 7600').
gpu_chipset(gpu25, 'Radeon RX 7800 XT').
gpu_chipset(gpu26, 'Radeon RX 7800 XT').
gpu_chipset(gpu27, 'Radeon RX 7800 XT').
gpu_chipset(gpu28, 'Radeon RX 6500 XT').
gpu_chipset(gpu29, 'Radeon RX 6500 XT').
gpu_chipset(gpu30, 'Radeon RX 6500 XT').

gpu_length(gpu01, 308).
gpu_length(gpu02, 227).
gpu_length(gpu03, 342).
gpu_length(gpu04, 308).
gpu_length(gpu05, 305).
gpu_length(gpu06, 261).
gpu_length(gpu07, 304).
gpu_length(gpu08, 348).
gpu_length(gpu09, 322).
gpu_length(gpu10, 360).
gpu_length(gpu11, 320).
gpu_length(gpu12, 288).
gpu_length(gpu13, 199).
gpu_length(gpu14, 227).
gpu_length(gpu15, 155).
gpu_length(gpu16, 189).
gpu_length(gpu17, 191).
gpu_length(gpu18, 162).
gpu_length(gpu19, 304).
gpu_length(gpu20, 348).
gpu_length(gpu21, 360).
gpu_length(gpu22, 240).
gpu_length(gpu23, 212).
gpu_length(gpu24, 245).
gpu_length(gpu25, 280).
gpu_length(gpu26, 335).
gpu_length(gpu27, 302).
gpu_length(gpu28, 152).
gpu_length(gpu29, 192).
gpu_length(gpu30, 240).

gpu_thickness(gpu01, 43).
gpu_thickness(gpu02, 49.6).
gpu_thickness(gpu03, 70.6).
gpu_thickness(gpu04, 52).
gpu_thickness(gpu05, 65).
gpu_thickness(gpu06, 50).
gpu_thickness(gpu07, 61).
gpu_thickness(gpu08, 72.6).
gpu_thickness(gpu09, 63).
gpu_thickness(gpu10, 72).
gpu_thickness(gpu11, 61.6).
gpu_thickness(gpu12, 56).
gpu_thickness(gpu13, 41).
gpu_thickness(gpu14, 49.6).
gpu_thickness(gpu15, 39).
gpu_thickness(gpu16, 42).
gpu_thickness(gpu17, 36).
gpu_thickness(gpu18, 40).
gpu_thickness(gpu19, 40.64).
gpu_thickness(gpu20, 72).
gpu_thickness(gpu21, 75).
gpu_thickness(gpu22, 44.07).
gpu_thickness(gpu23, 39).
gpu_thickness(gpu24, 49).
gpu_thickness(gpu25, 52.57).
gpu_thickness(gpu26, 52).
gpu_thickness(gpu27, 56).
gpu_thickness(gpu28, 36.07).
gpu_thickness(gpu29, 38).
gpu_thickness(gpu30, 42).

gpu_power(gpu01, 220).
gpu_power(gpu02, 220).
gpu_power(gpu03, 220).
gpu_power(gpu04, 285).
gpu_power(gpu05, 285).
gpu_power(gpu06, 285).
gpu_power(gpu07, 320).
gpu_power(gpu08, 320).
gpu_power(gpu09, 320).
gpu_power(gpu10, 304).
gpu_power(gpu11, 304).
gpu_power(gpu12, 304).
gpu_power(gpu13, 115).
gpu_power(gpu14, 115).
gpu_power(gpu15, 115).
gpu_power(gpu16, 70).
gpu_power(gpu17, 70).
gpu_power(gpu18, 70).
gpu_power(gpu19, 575).
gpu_power(gpu20, 575).
gpu_power(gpu21, 575).
gpu_power(gpu22, 165).
gpu_power(gpu23, 165).
gpu_power(gpu24, 165).
gpu_power(gpu25, 263).
gpu_power(gpu26, 263).
gpu_power(gpu27, 263).
gpu_power(gpu28, 113).
gpu_power(gpu29, 113).
gpu_power(gpu30, 113).

required_system_power(gpu01, 650).
required_system_power(gpu02, 750).
required_system_power(gpu03, 700).
required_system_power(gpu04, 700).
required_system_power(gpu05, 750).
required_system_power(gpu06, 750).
required_system_power(gpu07, 750).
required_system_power(gpu08, 750).
required_system_power(gpu09, 750).
required_system_power(gpu10, 850).
required_system_power(gpu11, 750).
required_system_power(gpu12, 850).
required_system_power(gpu13, 550).
required_system_power(gpu14, 550).
required_system_power(gpu15, 550).
required_system_power(gpu16, 300).
required_system_power(gpu17, 300).
required_system_power(gpu18, 300).
required_system_power(gpu19, 1000).
required_system_power(gpu20, 1000).
required_system_power(gpu21, 1000).
required_system_power(gpu22, 550).
required_system_power(gpu23, 550).
required_system_power(gpu24, 550).
required_system_power(gpu25, 700).
required_system_power(gpu26, 700).
required_system_power(gpu27, 700).
required_system_power(gpu28, 400).
required_system_power(gpu29, 400).
required_system_power(gpu30, 400).

sockets_6pin(gpu01, 0).
sockets_6pin(gpu02, 0).
sockets_6pin(gpu03, 0).
sockets_6pin(gpu04, 0).
sockets_6pin(gpu05, 0).
sockets_6pin(gpu06, 0).
sockets_6pin(gpu07, 0).
sockets_6pin(gpu08, 0).
sockets_6pin(gpu09, 0).
sockets_6pin(gpu10, 0).
sockets_6pin(gpu11, 0).
sockets_6pin(gpu12, 0).
sockets_6pin(gpu13, 0).
sockets_6pin(gpu14, 0).
sockets_6pin(gpu15, 0).
sockets_6pin(gpu16, 0).
sockets_6pin(gpu17, 0).
sockets_6pin(gpu18, 0).
sockets_6pin(gpu19, 0).
sockets_6pin(gpu20, 0).
sockets_6pin(gpu21, 0).
sockets_6pin(gpu22, 0).
sockets_6pin(gpu23, 0).
sockets_6pin(gpu24, 0).
sockets_6pin(gpu25, 0).
sockets_6pin(gpu26, 0).
sockets_6pin(gpu27, 0).
sockets_6pin(gpu28, 1).
sockets_6pin(gpu29, 1).
sockets_6pin(gpu30, 0).

sockets_8pin(gpu01, 0).
sockets_8pin(gpu02, 0).
sockets_8pin(gpu03, 0).
sockets_8pin(gpu04, 0).
sockets_8pin(gpu05, 0).
sockets_8pin(gpu06, 0).
sockets_8pin(gpu07, 0).
sockets_8pin(gpu08, 0).
sockets_8pin(gpu09, 0).
sockets_8pin(gpu10, 3).
sockets_8pin(gpu11, 2).
sockets_8pin(gpu12, 3).
sockets_8pin(gpu13, 1).
sockets_8pin(gpu14, 1).
sockets_8pin(gpu15, 1).
sockets_8pin(gpu16, 0).
sockets_8pin(gpu17, 0).
sockets_8pin(gpu18, 0).
sockets_8pin(gpu19, 0).
sockets_8pin(gpu20, 0).
sockets_8pin(gpu21, 0).
sockets_8pin(gpu22, 1).
sockets_8pin(gpu23, 1).
sockets_8pin(gpu24, 1).
sockets_8pin(gpu25, 2).
sockets_8pin(gpu26, 2).
sockets_8pin(gpu27, 2).
sockets_8pin(gpu28, 0).
sockets_8pin(gpu29, 0).
sockets_8pin(gpu30, 1).

sockets_16pin(gpu01, 1).
sockets_16pin(gpu02, 1).
sockets_16pin(gpu03, 1).
sockets_16pin(gpu04, 1).
sockets_16pin(gpu05, 1).
sockets_16pin(gpu06, 1).
sockets_16pin(gpu07, 1).
sockets_16pin(gpu08, 1).
sockets_16pin(gpu09, 1).
sockets_16pin(gpu10, 0).
sockets_16pin(gpu11, 0).
sockets_16pin(gpu12, 0).
sockets_16pin(gpu13, 0).
sockets_16pin(gpu14, 0).
sockets_16pin(gpu15, 0).
sockets_16pin(gpu16, 0).
sockets_16pin(gpu17, 0).
sockets_16pin(gpu18, 0).
sockets_16pin(gpu19, 1).
sockets_16pin(gpu20, 1).
sockets_16pin(gpu21, 1).
sockets_16pin(gpu22, 0).
sockets_16pin(gpu23, 0).
sockets_16pin(gpu24, 0).
sockets_16pin(gpu25, 0).
sockets_16pin(gpu26, 0).
sockets_16pin(gpu27, 0).
sockets_16pin(gpu28, 0).
sockets_16pin(gpu29, 0).
sockets_16pin(gpu30, 0).

min_16pin_watts(gpu01, 300).
min_16pin_watts(gpu02, 300).
min_16pin_watts(gpu03, 300).
min_16pin_watts(gpu04, 300).
min_16pin_watts(gpu05, 300).
min_16pin_watts(gpu06, 300).
min_16pin_watts(gpu07, 450).
min_16pin_watts(gpu08, 450).
min_16pin_watts(gpu09, 450).
min_16pin_watts(gpu19, 600).
min_16pin_watts(gpu20, 600).
min_16pin_watts(gpu21, 600).

adapter_8pin(gpu01, 2).
adapter_8pin(gpu02, 2).
adapter_8pin(gpu03, 2).
adapter_8pin(gpu04, 2).
adapter_8pin(gpu05, 2).
adapter_8pin(gpu06, 2).
adapter_8pin(gpu07, 3).
adapter_8pin(gpu08, 3).
adapter_8pin(gpu09, 3).
adapter_8pin(gpu19, 4).
adapter_8pin(gpu20, 4).
adapter_8pin(gpu21, 4).

% ---------- PSU (data/psu.csv) ----------

psu(psu01, 'Apex SL-275TFX').
psu(psu02, 'be quiet! TFX Power 3 300').
psu(psu03, 'Silverstone TX700-G').
psu(psu04, 'be quiet! SFX Power 3 300').
psu(psu05, 'Corsair SF600 (2018)').
psu(psu06, 'Corsair SF750 (2024)').
psu(psu07, 'Corsair SF1000 (2024)').
psu(psu08, 'Lian Li SP850').
psu(psu09, 'be quiet! SFX L Power').
psu(psu10, 'Silverstone SX1000-LPT').
psu(psu11, 'EVGA 400 N1').
psu(psu12, 'EVGA 500 W1').
psu(psu13, 'MSI MAG A650BN').
psu(psu14, 'MSI MAG A750BN PCIE5').
psu(psu15, 'MSI MAG A750GL PCIE5').
psu(psu16, 'MSI MAG A850GL PCIE5').
psu(psu17, 'Corsair HX1500i (2025)').
psu(psu18, 'Super Flower Leadex Titanium').
psu(psu19, 'SeaSonic PRIME PX-2200 ATX 3 (2024)').
psu(psu20, 'Corsair RM850x (2024)').
psu(psu21, 'Corsair RM1000x (2024)').
psu(psu22, 'Corsair RM750e (2025)').
psu(psu23, 'Corsair RM650 (2019)').
psu(psu24, 'Corsair CX650M (2021)').
psu(psu25, 'be quiet! Pure Power 12').
psu(psu26, 'be quiet! Dark Power 13').
psu(psu27, 'NZXT C650 (2022)').
psu(psu28, 'Cooler Master MWE BRONZE 550 V3').
psu(psu29, 'NZXT C850 (2024)').
psu(psu30, 'Thermaltake Smart').

wattage(psu01, 275).
wattage(psu02, 300).
wattage(psu03, 700).
wattage(psu04, 300).
wattage(psu05, 600).
wattage(psu06, 750).
wattage(psu07, 1000).
wattage(psu08, 850).
wattage(psu09, 600).
wattage(psu10, 1000).
wattage(psu11, 400).
wattage(psu12, 500).
wattage(psu13, 650).
wattage(psu14, 750).
wattage(psu15, 750).
wattage(psu16, 850).
wattage(psu17, 1500).
wattage(psu18, 2800).
wattage(psu19, 2200).
wattage(psu20, 850).
wattage(psu21, 1000).
wattage(psu22, 750).
wattage(psu23, 650).
wattage(psu24, 650).
wattage(psu25, 750).
wattage(psu26, 850).
wattage(psu27, 650).
wattage(psu28, 550).
wattage(psu29, 850).
wattage(psu30, 500).

psu_length(psu01, 146).
psu_length(psu02, 175).
psu_length(psu03, 175).
psu_length(psu04, 100).
psu_length(psu05, 100).
psu_length(psu06, 100).
psu_length(psu07, 100).
psu_length(psu08, 100).
psu_length(psu09, 130).
psu_length(psu10, 130).
psu_length(psu11, 140).
psu_length(psu12, 140).
psu_length(psu13, 140).
psu_length(psu14, 140).
psu_length(psu15, 140).
psu_length(psu16, 140).
psu_length(psu17, 200).
psu_length(psu18, 200).
psu_length(psu19, 210).
psu_length(psu20, 160).
psu_length(psu21, 160).
psu_length(psu22, 140).
psu_length(psu23, 160).
psu_length(psu24, 140).
psu_length(psu25, 160).
psu_length(psu26, 175).
psu_length(psu27, 150).
psu_length(psu28, 140).
psu_length(psu29, 160).
psu_length(psu30, 140).

plugs_6pin(psu01, 0).
plugs_6pin(psu02, 0).
plugs_6pin(psu03, 0).
plugs_6pin(psu04, 0).
plugs_6pin(psu05, 0).
plugs_6pin(psu06, 0).
plugs_6pin(psu07, 0).
plugs_6pin(psu08, 0).
plugs_6pin(psu09, 0).
plugs_6pin(psu10, 0).
plugs_6pin(psu11, 1).
plugs_6pin(psu12, 0).
plugs_6pin(psu13, 0).
plugs_6pin(psu14, 0).
plugs_6pin(psu15, 0).
plugs_6pin(psu16, 0).
plugs_6pin(psu17, 0).
plugs_6pin(psu18, 0).
plugs_6pin(psu19, 0).
plugs_6pin(psu20, 0).
plugs_6pin(psu21, 0).
plugs_6pin(psu22, 0).
plugs_6pin(psu23, 0).
plugs_6pin(psu24, 0).
plugs_6pin(psu25, 0).
plugs_6pin(psu26, 0).
plugs_6pin(psu27, 0).
plugs_6pin(psu28, 0).
plugs_6pin(psu29, 0).
plugs_6pin(psu30, 0).

plugs_8pin(psu01, 0).
plugs_8pin(psu02, 1).
plugs_8pin(psu03, 4).
plugs_8pin(psu04, 1).
plugs_8pin(psu05, 2).
plugs_8pin(psu06, 2).
plugs_8pin(psu07, 4).
plugs_8pin(psu08, 3).
plugs_8pin(psu09, 4).
plugs_8pin(psu10, 6).
plugs_8pin(psu11, 1).
plugs_8pin(psu12, 2).
plugs_8pin(psu13, 2).
plugs_8pin(psu14, 2).
plugs_8pin(psu15, 3).
plugs_8pin(psu16, 4).
plugs_8pin(psu17, 5).
plugs_8pin(psu18, 6).
plugs_8pin(psu19, 4).
plugs_8pin(psu20, 3).
plugs_8pin(psu21, 4).
plugs_8pin(psu22, 3).
plugs_8pin(psu23, 4).
plugs_8pin(psu24, 2).
plugs_8pin(psu25, 3).
plugs_8pin(psu26, 4).
plugs_8pin(psu27, 4).
plugs_8pin(psu28, 2).
plugs_8pin(psu29, 3).
plugs_8pin(psu30, 2).

plugs_16pin(psu01, 0).
plugs_16pin(psu02, 0).
plugs_16pin(psu03, 0).
plugs_16pin(psu04, 0).
plugs_16pin(psu05, 0).
plugs_16pin(psu06, 1).
plugs_16pin(psu07, 1).
plugs_16pin(psu08, 1).
plugs_16pin(psu09, 0).
plugs_16pin(psu10, 0).
plugs_16pin(psu11, 0).
plugs_16pin(psu12, 0).
plugs_16pin(psu13, 0).
plugs_16pin(psu14, 1).
plugs_16pin(psu15, 1).
plugs_16pin(psu16, 1).
plugs_16pin(psu17, 2).
plugs_16pin(psu18, 4).
plugs_16pin(psu19, 4).
plugs_16pin(psu20, 1).
plugs_16pin(psu21, 1).
plugs_16pin(psu22, 1).
plugs_16pin(psu23, 0).
plugs_16pin(psu24, 0).
plugs_16pin(psu25, 1).
plugs_16pin(psu26, 1).
plugs_16pin(psu27, 0).
plugs_16pin(psu28, 0).
plugs_16pin(psu29, 1).
plugs_16pin(psu30, 0).

watts_16pin(psu06, 600).
watts_16pin(psu07, 600).
watts_16pin(psu08, 600).
watts_16pin(psu14, 300).
watts_16pin(psu15, 450).
watts_16pin(psu16, 600).
watts_16pin(psu17, 600).
watts_16pin(psu18, 600).
watts_16pin(psu19, 600).
watts_16pin(psu20, 600).
watts_16pin(psu21, 600).
watts_16pin(psu22, 600).
watts_16pin(psu25, 600).
watts_16pin(psu26, 600).
watts_16pin(psu29, 600).

has_psu_form_factor(psu01, 'TFX').
has_psu_form_factor(psu02, 'TFX').
has_psu_form_factor(psu03, 'TFX').
has_psu_form_factor(psu04, 'SFX').
has_psu_form_factor(psu05, 'SFX').
has_psu_form_factor(psu06, 'SFX').
has_psu_form_factor(psu07, 'SFX').
has_psu_form_factor(psu08, 'SFX').
has_psu_form_factor(psu09, 'SFX').
has_psu_form_factor(psu10, 'SFX').
has_psu_form_factor(psu11, 'ATX').
has_psu_form_factor(psu12, 'ATX').
has_psu_form_factor(psu13, 'ATX').
has_psu_form_factor(psu14, 'ATX').
has_psu_form_factor(psu15, 'ATX').
has_psu_form_factor(psu16, 'ATX').
has_psu_form_factor(psu17, 'ATX').
has_psu_form_factor(psu18, 'ATX').
has_psu_form_factor(psu19, 'ATX').
has_psu_form_factor(psu20, 'ATX').
has_psu_form_factor(psu21, 'ATX').
has_psu_form_factor(psu22, 'ATX').
has_psu_form_factor(psu23, 'ATX').
has_psu_form_factor(psu24, 'ATX').
has_psu_form_factor(psu25, 'ATX').
has_psu_form_factor(psu26, 'ATX').
has_psu_form_factor(psu27, 'ATX').
has_psu_form_factor(psu28, 'ATX').
has_psu_form_factor(psu29, 'ATX').
has_psu_form_factor(psu30, 'ATX').

% ---------- Case (data/case.csv) ----------

case(case01, 'Corsair 4000D Airflow').
case(case02, 'Corsair 5000D AIRFLOW').
case(case03, 'Lian Li LANCOOL 216').
case(case04, 'NZXT H5 Flow (2024)').
case(case05, 'NZXT H9 Flow (2023)').
case(case06, 'Fractal Design North').
case(case07, 'Fractal Design Define 7 Compact').
case(case08, 'Phanteks XT PRO').
case(case09, 'HYTE Y60').
case(case10, 'Lian Li O11 Dynamic EVO').
case(case11, 'Corsair 7000D AIRFLOW').
case(case12, 'Fractal Design Define 7 XL').
case(case13, 'Phanteks Enthoo Pro Tempered Glass').
case(case14, 'Fractal Design Pop Air').
case(case15, 'Cooler Master MasterBox Q300L').
case(case16, 'Lian Li A3-mATX').
case(case17, 'Cooler Master MasterBox MB311L ARGB').
case(case18, 'Fractal Design Pop Mini Air').
case(case19, 'Fractal Design Node 304').
case(case20, 'Corsair 2000D AIRFLOW').
case(case21, 'Fractal Design Ridge PCIe 4.0').
case(case22, 'Fractal Design Meshify 2 Nano').
case(case23, 'Cooler Master MasterBox NR200P').
case(case24, 'Fractal Design Terra').
case(case25, 'Fractal Design Node 202').
case(case26, 'Corsair 3000D AIRFLOW').
case(case27, 'Silverstone SUGO 17').
case(case28, 'Thermaltake Level 20 VT').
case(case29, 'Cooler Master Elite 344').
case(case30, 'Thermaltake Core X5').

case_type(case01, 'ATX Mid Tower').
case_type(case02, 'ATX Mid Tower').
case_type(case03, 'ATX Mid Tower').
case_type(case04, 'ATX Mid Tower').
case_type(case05, 'ATX Mid Tower').
case_type(case06, 'ATX Mid Tower').
case_type(case07, 'ATX Mid Tower').
case_type(case08, 'ATX Mid Tower').
case_type(case09, 'ATX Mid Tower').
case_type(case10, 'ATX Mid Tower').
case_type(case11, 'ATX Full Tower').
case_type(case12, 'ATX Full Tower').
case_type(case13, 'ATX Full Tower').
case_type(case14, 'ATX Mid Tower').
case_type(case15, 'MicroATX Mini Tower').
case_type(case16, 'MicroATX Mini Tower').
case_type(case17, 'MicroATX Mid Tower').
case_type(case18, 'MicroATX Mid Tower').
case_type(case19, 'Mini ITX Tower').
case_type(case20, 'Mini ITX Tower').
case_type(case21, 'Mini ITX Tower').
case_type(case22, 'Mini ITX Tower').
case_type(case23, 'Mini ITX Desktop').
case_type(case24, 'Mini ITX Desktop').
case_type(case25, 'HTPC').
case_type(case26, 'ATX Mid Tower').
case_type(case27, 'MicroATX Desktop').
case_type(case28, 'MicroATX Desktop').
case_type(case29, 'ATX Mini Tower').
case_type(case30, 'ATX Desktop').

max_gpu_length(case01, 360).
max_gpu_length(case02, 420).
max_gpu_length(case03, 392).
max_gpu_length(case04, 410).
max_gpu_length(case05, 435).
max_gpu_length(case06, 355).
max_gpu_length(case07, 341).
max_gpu_length(case08, 415).
max_gpu_length(case09, 375).
max_gpu_length(case10, 426).
max_gpu_length(case11, 450).
max_gpu_length(case12, 530).
max_gpu_length(case13, 347).
max_gpu_length(case14, 405).
max_gpu_length(case15, 360).
max_gpu_length(case16, 415).
max_gpu_length(case17, 344).
max_gpu_length(case18, 365).
max_gpu_length(case19, 170).
max_gpu_length(case20, 365).
max_gpu_length(case21, 335).
max_gpu_length(case22, 331).
max_gpu_length(case23, 330).
max_gpu_length(case24, 322).
max_gpu_length(case25, 310).
max_gpu_length(case26, 360).
max_gpu_length(case27, 400).
max_gpu_length(case28, 350).
max_gpu_length(case29, 250).
max_gpu_length(case30, 330).

max_gpu_thickness(case01, 142.24).
max_gpu_thickness(case02, 142.24).
max_gpu_thickness(case03, 142.24).
max_gpu_thickness(case04, 142.24).
max_gpu_thickness(case05, 142.24).
max_gpu_thickness(case06, 142.24).
max_gpu_thickness(case07, 142.24).
max_gpu_thickness(case08, 142.24).
max_gpu_thickness(case09, 75).
max_gpu_thickness(case10, 162.56).
max_gpu_thickness(case11, 162.56).
max_gpu_thickness(case12, 182.88).
max_gpu_thickness(case13, 162.56).
max_gpu_thickness(case14, 142.24).
max_gpu_thickness(case15, 81.28).
max_gpu_thickness(case16, 81.28).
max_gpu_thickness(case17, 81.28).
max_gpu_thickness(case18, 81.28).
max_gpu_thickness(case19, 45).
max_gpu_thickness(case20, 60.96).
max_gpu_thickness(case21, 57).
max_gpu_thickness(case22, 57).
max_gpu_thickness(case23, 60).
max_gpu_thickness(case24, 72).
max_gpu_thickness(case25, 47).
max_gpu_thickness(case26, 142.24).
max_gpu_thickness(case27, 81.28).
max_gpu_thickness(case28, 101.6).
max_gpu_thickness(case29, 81.28).
max_gpu_thickness(case30, 162.56).

max_cooler_height(case01, 170).
max_cooler_height(case02, 170).
max_cooler_height(case03, 180.5).
max_cooler_height(case04, 170).
max_cooler_height(case05, 165).
max_cooler_height(case06, 170).
max_cooler_height(case07, 169).
max_cooler_height(case08, 184).
max_cooler_height(case09, 160).
max_cooler_height(case10, 167).
max_cooler_height(case11, 190).
max_cooler_height(case12, 185).
max_cooler_height(case13, 185).
max_cooler_height(case14, 170).
max_cooler_height(case15, 159).
max_cooler_height(case16, 165).
max_cooler_height(case17, 166).
max_cooler_height(case18, 170).
max_cooler_height(case19, 165).
max_cooler_height(case20, 90).
max_cooler_height(case21, 70).
max_cooler_height(case22, 167).
max_cooler_height(case23, 155).
max_cooler_height(case24, 48).
max_cooler_height(case25, 56).
max_cooler_height(case26, 170).
max_cooler_height(case27, 158).
max_cooler_height(case28, 185).
max_cooler_height(case29, 148).
max_cooler_height(case30, 230).

max_psu_length(case01, 180).
max_psu_length(case02, 225).
max_psu_length(case03, 220).
max_psu_length(case04, 200).
max_psu_length(case05, 200).
max_psu_length(case06, 155).
max_psu_length(case07, 165).
max_psu_length(case08, 270).
max_psu_length(case09, 235).
max_psu_length(case10, 220).
max_psu_length(case11, 225).
max_psu_length(case12, 250).
max_psu_length(case13, 318).
max_psu_length(case14, 170).
max_psu_length(case15, 160).
max_psu_length(case16, 220).
max_psu_length(case17, 140).
max_psu_length(case18, 150).
max_psu_length(case19, 160).
max_psu_length(case20, 130).
max_psu_length(case21, 130).
max_psu_length(case22, 165).
max_psu_length(case23, 130).
max_psu_length(case24, 130).
max_psu_length(case25, 130).
max_psu_length(case26, 180).
max_psu_length(case27, 140).
max_psu_length(case28, 200).
max_psu_length(case29, 270).
max_psu_length(case30, 220).

max_gpu_length_removed(case07, 360).
max_gpu_length_removed(case13, 472).
max_gpu_length_removed(case19, 310).
max_gpu_length_removed(case29, 363).
max_gpu_length_removed(case30, 480).

gpu_removable_part(case07, 'the front fan').
gpu_removable_part(case13, 'the HDD cage').
gpu_removable_part(case19, 'two drive brackets').
gpu_removable_part(case29, 'the 2nd HDD cage').
gpu_removable_part(case30, 'the ODD cage').

max_psu_length_removed(case01, 220).
max_psu_length_removed(case06, 255).
max_psu_length_removed(case07, 200).
max_psu_length_removed(case17, 325).
max_psu_length_removed(case22, 200).
max_psu_length_removed(case26, 220).

psu_removable_part(case01, 'the drive cage').
psu_removable_part(case06, 'one HDD tray').
psu_removable_part(case07, 'the hard drive cage').
psu_removable_part(case17, 'the HDD cage (and no front radiator)').
psu_removable_part(case22, 'the HDD tray and modular air duct').
psu_removable_part(case26, 'the HDD cage').

fits_form_factor(case01, 'ATX').
fits_form_factor(case01, 'Micro ATX').
fits_form_factor(case01, 'Mini ITX').
fits_form_factor(case01, 'EATX').
fits_form_factor(case02, 'Mini ITX').
fits_form_factor(case02, 'Micro ATX').
fits_form_factor(case02, 'ATX').
fits_form_factor(case02, 'EATX').
fits_form_factor(case03, 'EATX').
fits_form_factor(case03, 'ATX').
fits_form_factor(case03, 'Micro ATX').
fits_form_factor(case03, 'Mini ITX').
fits_form_factor(case04, 'EATX').
fits_form_factor(case04, 'ATX').
fits_form_factor(case04, 'Micro ATX').
fits_form_factor(case04, 'Mini ITX').
fits_form_factor(case05, 'ATX').
fits_form_factor(case05, 'Micro ATX').
fits_form_factor(case05, 'Mini ITX').
fits_form_factor(case06, 'ATX').
fits_form_factor(case06, 'Micro ATX').
fits_form_factor(case06, 'Mini ITX').
fits_form_factor(case07, 'ATX').
fits_form_factor(case07, 'Micro ATX').
fits_form_factor(case07, 'Mini ITX').
fits_form_factor(case08, 'EATX').
fits_form_factor(case08, 'ATX').
fits_form_factor(case08, 'Micro ATX').
fits_form_factor(case08, 'Mini ITX').
fits_form_factor(case09, 'EATX').
fits_form_factor(case09, 'ATX').
fits_form_factor(case09, 'Micro ATX').
fits_form_factor(case09, 'Mini ITX').
fits_form_factor(case10, 'EATX').
fits_form_factor(case10, 'ATX').
fits_form_factor(case10, 'Micro ATX').
fits_form_factor(case10, 'Mini ITX').
fits_form_factor(case11, 'Mini ITX').
fits_form_factor(case11, 'Micro ATX').
fits_form_factor(case11, 'ATX').
fits_form_factor(case11, 'EATX').
fits_form_factor(case12, 'EATX').
fits_form_factor(case12, 'ATX').
fits_form_factor(case12, 'Micro ATX').
fits_form_factor(case12, 'Mini ITX').
fits_form_factor(case13, 'EATX').
fits_form_factor(case13, 'ATX').
fits_form_factor(case13, 'Micro ATX').
fits_form_factor(case13, 'Mini ITX').
fits_form_factor(case14, 'ATX').
fits_form_factor(case14, 'Micro ATX').
fits_form_factor(case14, 'Mini ITX').
fits_form_factor(case15, 'Micro ATX').
fits_form_factor(case15, 'Mini ITX').
fits_form_factor(case16, 'Micro ATX').
fits_form_factor(case16, 'Mini ITX').
fits_form_factor(case17, 'Micro ATX').
fits_form_factor(case17, 'Mini ITX').
fits_form_factor(case18, 'Micro ATX').
fits_form_factor(case18, 'Mini ITX').
fits_form_factor(case19, 'Mini ITX').
fits_form_factor(case20, 'Mini ITX').
fits_form_factor(case21, 'Mini ITX').
fits_form_factor(case22, 'Mini ITX').
fits_form_factor(case23, 'Mini ITX').
fits_form_factor(case24, 'Mini ITX').
fits_form_factor(case25, 'Mini ITX').
fits_form_factor(case26, 'ATX').
fits_form_factor(case26, 'Micro ATX').
fits_form_factor(case26, 'Mini ITX').
fits_form_factor(case27, 'Micro ATX').
fits_form_factor(case27, 'Mini ITX').
fits_form_factor(case28, 'Mini ITX').
fits_form_factor(case28, 'Micro ATX').
fits_form_factor(case29, 'Micro ATX').
fits_form_factor(case29, 'Mini ITX').
fits_form_factor(case30, 'Mini ITX').
fits_form_factor(case30, 'Micro ATX').
fits_form_factor(case30, 'ATX').
fits_form_factor(case30, 'EATX').

fits_psu(case01, 'ATX').
fits_psu(case02, 'ATX').
fits_psu(case03, 'ATX').
fits_psu(case04, 'ATX').
fits_psu(case05, 'ATX').
fits_psu(case06, 'ATX').
fits_psu(case07, 'ATX').
fits_psu(case08, 'ATX').
fits_psu(case09, 'ATX').
fits_psu(case10, 'ATX').
fits_psu(case11, 'ATX').
fits_psu(case12, 'ATX').
fits_psu(case13, 'ATX').
fits_psu(case14, 'ATX').
fits_psu(case15, 'ATX').
fits_psu(case16, 'ATX').
fits_psu(case16, 'SFX').
fits_psu(case17, 'ATX').
fits_psu(case18, 'ATX').
fits_psu(case19, 'ATX').
fits_psu(case20, 'SFX').
fits_psu(case21, 'SFX').
fits_psu(case22, 'ATX').
fits_psu(case23, 'SFX').
fits_psu(case24, 'SFX').
fits_psu(case25, 'SFX').
fits_psu(case26, 'ATX').
fits_psu(case27, 'ATX').
fits_psu(case27, 'SFX').
fits_psu(case28, 'ATX').
fits_psu(case29, 'ATX').
fits_psu(case30, 'ATX').

fits_radiator(case01, '120').
fits_radiator(case01, '140').
fits_radiator(case01, '240').
fits_radiator(case01, '280').
fits_radiator(case01, '360').
fits_radiator(case02, '120').
fits_radiator(case02, '140').
fits_radiator(case02, '240').
fits_radiator(case02, '280').
fits_radiator(case02, '360').
fits_radiator(case03, '240').
fits_radiator(case03, '280').
fits_radiator(case03, '360').
fits_radiator(case04, '120').
fits_radiator(case04, '140').
fits_radiator(case04, '240').
fits_radiator(case04, '280').
fits_radiator(case04, '360').
fits_radiator(case05, '120').
fits_radiator(case05, '140').
fits_radiator(case05, '240').
fits_radiator(case05, '280').
fits_radiator(case05, '360').
fits_radiator(case06, '120').
fits_radiator(case06, '140').
fits_radiator(case06, '240').
fits_radiator(case06, '280').
fits_radiator(case06, '360').
fits_radiator(case07, '120').
fits_radiator(case07, '140').
fits_radiator(case07, '240').
fits_radiator(case07, '280').
fits_radiator(case07, '360').
fits_radiator(case08, '120').
fits_radiator(case08, '240').
fits_radiator(case08, '360').
fits_radiator(case09, '120').
fits_radiator(case09, '140').
fits_radiator(case09, '240').
fits_radiator(case09, '280').
fits_radiator(case09, '360').
fits_radiator(case10, '280').
fits_radiator(case10, '360').
fits_radiator(case11, '120').
fits_radiator(case11, '140').
fits_radiator(case11, '240').
fits_radiator(case11, '280').
fits_radiator(case11, '360').
fits_radiator(case11, '420').
fits_radiator(case11, '480').
fits_radiator(case12, '120').
fits_radiator(case12, '140').
fits_radiator(case12, '240').
fits_radiator(case12, '280').
fits_radiator(case12, '360').
fits_radiator(case12, '420').
fits_radiator(case12, '480').
fits_radiator(case13, '120').
fits_radiator(case13, '140').
fits_radiator(case13, '240').
fits_radiator(case13, '280').
fits_radiator(case13, '360').
fits_radiator(case13, '420').
fits_radiator(case14, '120').
fits_radiator(case14, '240').
fits_radiator(case14, '280').
fits_radiator(case15, '120').
fits_radiator(case15, '240').
fits_radiator(case16, '240').
fits_radiator(case16, '280').
fits_radiator(case16, '360').
fits_radiator(case17, '120').
fits_radiator(case17, '140').
fits_radiator(case17, '240').
fits_radiator(case17, '280').
fits_radiator(case18, '120').
fits_radiator(case18, '240').
fits_radiator(case19, '120').
fits_radiator(case19, '140').
fits_radiator(case20, '120').
fits_radiator(case20, '140').
fits_radiator(case20, '240').
fits_radiator(case20, '280').
fits_radiator(case20, '360').
fits_radiator(case21, '120').
fits_radiator(case22, '120').
fits_radiator(case22, '140').
fits_radiator(case22, '240').
fits_radiator(case22, '280').
fits_radiator(case23, '120').
fits_radiator(case23, '140').
fits_radiator(case23, '240').
fits_radiator(case23, '280').
fits_radiator(case24, '120').
fits_radiator(case26, '120').
fits_radiator(case26, '140').
fits_radiator(case26, '240').
fits_radiator(case26, '280').
fits_radiator(case26, '360').
fits_radiator(case27, '120').
fits_radiator(case27, '140').
fits_radiator(case27, '240').
fits_radiator(case27, '280').
fits_radiator(case27, '360').
fits_radiator(case28, '120').
fits_radiator(case28, '140').
fits_radiator(case28, '240').
fits_radiator(case28, '280').
fits_radiator(case30, '120').
fits_radiator(case30, '140').
fits_radiator(case30, '240').
fits_radiator(case30, '280').
fits_radiator(case30, '360').

% ---------- SSD (data/ssd.csv) ----------

ssd(ssd01, 'Samsung 970 Evo Plus 1000 GB').
ssd(ssd02, 'Samsung 990 Pro 2000 GB').
ssd(ssd03, 'Samsung 990 Pro 1000 GB').
ssd(ssd04, 'Samsung 980 Pro 1000 GB').
ssd(ssd05, 'Western Digital WD_Black SN850X 1000 GB').
ssd(ssd06, 'Western Digital Black SN770 1000 GB').
ssd(ssd07, 'Western Digital WD_BLACK SN770M 1000 GB').
ssd(ssd08, 'Crucial T500 1000 GB').
ssd(ssd09, 'Crucial T700 2000 GB').
ssd(ssd10, 'Crucial T705 2000 GB').
ssd(ssd11, 'Kingston NV2 1000 GB').
ssd(ssd12, 'Crucial P3 Plus 1000 GB').
ssd(ssd13, 'Crucial P3 Plus 2000 GB').
ssd(ssd14, 'Samsung 980 500 GB').
ssd(ssd15, 'Crucial MX500 1000 GB').
ssd(ssd16, 'Western Digital Blue SA510 1000 GB').
ssd(ssd17, 'Western Digital Blue SA510 500 GB').
ssd(ssd18, 'Kingston A400 480 GB').
ssd(ssd19, 'Western Digital Blue 500 GB').
ssd(ssd20, 'Corsair MP600 CORE MINI 1000 GB').
ssd(ssd21, 'ADATA LEGEND 820 1000 GB').
ssd(ssd22, 'Crucial P310 1000 GB').
ssd(ssd23, 'KIOXIA BG4 256 GB').
ssd(ssd24, 'Corsair MP600 MICRO 1000 GB').
ssd(ssd25, 'Inland TN325 512 GB').
ssd(ssd26, 'ADATA Premier SP600NS34 256 GB').
ssd(ssd27, 'Transcend MTS600 256 GB').
ssd(ssd28, 'Micron 7400 PRO 1920 GB').
ssd(ssd29, 'Micron 7400 PRO 3840 GB').
ssd(ssd30, 'Intel DC P4511 1000 GB').

capacity(ssd01, 1000).
capacity(ssd02, 2000).
capacity(ssd03, 1000).
capacity(ssd04, 1000).
capacity(ssd05, 1000).
capacity(ssd06, 1000).
capacity(ssd07, 1000).
capacity(ssd08, 1000).
capacity(ssd09, 2000).
capacity(ssd10, 2000).
capacity(ssd11, 1000).
capacity(ssd12, 1000).
capacity(ssd13, 2000).
capacity(ssd14, 500).
capacity(ssd15, 1000).
capacity(ssd16, 1000).
capacity(ssd17, 500).
capacity(ssd18, 480).
capacity(ssd19, 500).
capacity(ssd20, 1000).
capacity(ssd21, 1000).
capacity(ssd22, 1000).
capacity(ssd23, 256).
capacity(ssd24, 1000).
capacity(ssd25, 512).
capacity(ssd26, 256).
capacity(ssd27, 256).
capacity(ssd28, 1920).
capacity(ssd29, 3840).
capacity(ssd30, 1000).

uses_interface(ssd01, 'NVMe').
uses_interface(ssd02, 'NVMe').
uses_interface(ssd03, 'NVMe').
uses_interface(ssd04, 'NVMe').
uses_interface(ssd05, 'NVMe').
uses_interface(ssd06, 'NVMe').
uses_interface(ssd07, 'NVMe').
uses_interface(ssd08, 'NVMe').
uses_interface(ssd09, 'NVMe').
uses_interface(ssd10, 'NVMe').
uses_interface(ssd11, 'NVMe').
uses_interface(ssd12, 'NVMe').
uses_interface(ssd13, 'NVMe').
uses_interface(ssd14, 'NVMe').
uses_interface(ssd15, 'SATA').
uses_interface(ssd16, 'SATA').
uses_interface(ssd17, 'SATA').
uses_interface(ssd18, 'SATA').
uses_interface(ssd19, 'SATA').
uses_interface(ssd20, 'NVMe').
uses_interface(ssd21, 'NVMe').
uses_interface(ssd22, 'NVMe').
uses_interface(ssd23, 'NVMe').
uses_interface(ssd24, 'NVMe').
uses_interface(ssd25, 'NVMe').
uses_interface(ssd26, 'SATA').
uses_interface(ssd27, 'SATA').
uses_interface(ssd28, 'NVMe').
uses_interface(ssd29, 'NVMe').
uses_interface(ssd30, 'NVMe').

has_size(ssd01, '2280').
has_size(ssd02, '2280').
has_size(ssd03, '2280').
has_size(ssd04, '2280').
has_size(ssd05, '2280').
has_size(ssd06, '2280').
has_size(ssd07, '2230').
has_size(ssd08, '2280').
has_size(ssd09, '2280').
has_size(ssd10, '2280').
has_size(ssd11, '2280').
has_size(ssd12, '2280').
has_size(ssd13, '2280').
has_size(ssd14, '2280').
has_size(ssd15, '2280').
has_size(ssd16, '2280').
has_size(ssd17, '2280').
has_size(ssd18, '2280').
has_size(ssd19, '2280').
has_size(ssd20, '2230').
has_size(ssd21, '2230').
has_size(ssd22, '2280').
has_size(ssd23, '2230').
has_size(ssd24, '2242').
has_size(ssd25, '2242').
has_size(ssd26, '2242').
has_size(ssd27, '2260').
has_size(ssd28, '22110').
has_size(ssd29, '22110').
has_size(ssd30, '22110').

% ---------- Cooler (data/cooler.csv) ----------

cooler(cool01, 'Noctua NH-D15').
cooler(cool02, 'Noctua NH-D15 G2').
cooler(cool03, 'Thermalright Peerless Assassin 120 SE').
cooler(cool04, 'Thermalright Phantom Spirit 120 SE').
cooler(cool05, 'AMD Wraith Prism').
cooler(cool06, 'Noctua NH-U12S redux').
cooler(cool07, 'Noctua NH-U14S').
cooler(cool08, 'Noctua NH-U9S').
cooler(cool09, 'Noctua NH-L12S').
cooler(cool10, 'Noctua NH-L9a-AM4').
cooler(cool11, 'Noctua NH-L9i-17xx').
cooler(cool12, 'be quiet! Dark Rock Pro 5').
cooler(cool13, 'be quiet! Dark Rock 5').
cooler(cool14, 'be quiet! Pure Rock 2 FX').
cooler(cool15, 'Thermalright Assassin X 120 Refined SE').
cooler(cool16, 'Cooler Master Hyper 212 Black Edition').
cooler(cool17, 'ARCTIC Freezer 36').
cooler(cool18, 'Thermalright AXP90-X47').
cooler(cool19, 'ID-COOLING IS-55 ARGB').
cooler(cool20, 'NZXT Kraken 120').
cooler(cool21, 'Corsair H60 (2018)').
cooler(cool22, 'ARCTIC Liquid Freezer III 240').
cooler(cool23, 'NZXT Kraken 240').
cooler(cool24, 'ARCTIC Liquid Freezer III 280').
cooler(cool25, 'Corsair H115i RGB PLATINUM').
cooler(cool26, 'ARCTIC Liquid Freezer III Pro 360').
cooler(cool27, 'Corsair iCUE H150i ELITE CAPELLIX XT').
cooler(cool28, 'Lian Li Galahad II Lite Performance').
cooler(cool29, 'ARCTIC Liquid Freezer III 420').
cooler(cool30, 'Corsair iCUE H170i ELITE CAPELLIX XT').

cooler_type(cool01, air).
cooler_type(cool02, air).
cooler_type(cool03, air).
cooler_type(cool04, air).
cooler_type(cool05, air).
cooler_type(cool06, air).
cooler_type(cool07, air).
cooler_type(cool08, air).
cooler_type(cool09, air).
cooler_type(cool10, air).
cooler_type(cool11, air).
cooler_type(cool12, air).
cooler_type(cool13, air).
cooler_type(cool14, air).
cooler_type(cool15, air).
cooler_type(cool16, air).
cooler_type(cool17, air).
cooler_type(cool18, air).
cooler_type(cool19, air).
cooler_type(cool20, liquid).
cooler_type(cool21, liquid).
cooler_type(cool22, liquid).
cooler_type(cool23, liquid).
cooler_type(cool24, liquid).
cooler_type(cool25, liquid).
cooler_type(cool26, liquid).
cooler_type(cool27, liquid).
cooler_type(cool28, liquid).
cooler_type(cool29, liquid).
cooler_type(cool30, liquid).

cooler_height(cool01, 168).
cooler_height(cool02, 168).
cooler_height(cool03, 155).
cooler_height(cool04, 154).
cooler_height(cool05, 93).
cooler_height(cool06, 158).
cooler_height(cool07, 165).
cooler_height(cool08, 125).
cooler_height(cool09, 70).
cooler_height(cool10, 37).
cooler_height(cool11, 37).
cooler_height(cool12, 168).
cooler_height(cool13, 161).
cooler_height(cool14, 155).
cooler_height(cool15, 148).
cooler_height(cool16, 158.8).
cooler_height(cool17, 159).
cooler_height(cool18, 47).
cooler_height(cool19, 55).

supports_socket(cool01, 'AM4').
supports_socket(cool01, 'AM5').
supports_socket(cool01, 'LGA1700').
supports_socket(cool01, 'LGA1851').
supports_socket(cool02, 'AM4').
supports_socket(cool02, 'AM5').
supports_socket(cool02, 'LGA1700').
supports_socket(cool02, 'LGA1851').
supports_socket(cool03, 'AM4').
supports_socket(cool03, 'AM5').
supports_socket(cool03, 'LGA1700').
supports_socket(cool03, 'LGA1851').
supports_socket(cool04, 'AM4').
supports_socket(cool04, 'AM5').
supports_socket(cool04, 'LGA1700').
supports_socket(cool04, 'LGA1851').
supports_socket(cool05, 'AM4').
supports_socket(cool05, 'AM5').
supports_socket(cool06, 'AM4').
supports_socket(cool06, 'AM5').
supports_socket(cool06, 'LGA1700').
supports_socket(cool06, 'LGA1851').
supports_socket(cool07, 'AM4').
supports_socket(cool07, 'AM5').
supports_socket(cool07, 'LGA1700').
supports_socket(cool07, 'LGA1851').
supports_socket(cool08, 'AM4').
supports_socket(cool08, 'AM5').
supports_socket(cool08, 'LGA1700').
supports_socket(cool08, 'LGA1851').
supports_socket(cool09, 'AM4').
supports_socket(cool09, 'AM5').
supports_socket(cool09, 'LGA1700').
supports_socket(cool09, 'LGA1851').
supports_socket(cool10, 'AM4').
supports_socket(cool11, 'LGA1700').
supports_socket(cool11, 'LGA1851').
supports_socket(cool12, 'AM4').
supports_socket(cool12, 'AM5').
supports_socket(cool12, 'LGA1700').
supports_socket(cool12, 'LGA1851').
supports_socket(cool13, 'AM4').
supports_socket(cool13, 'AM5').
supports_socket(cool13, 'LGA1700').
supports_socket(cool13, 'LGA1851').
supports_socket(cool14, 'AM4').
supports_socket(cool14, 'AM5').
supports_socket(cool14, 'LGA1700').
supports_socket(cool15, 'AM4').
supports_socket(cool15, 'AM5').
supports_socket(cool15, 'LGA1700').
supports_socket(cool15, 'LGA1851').
supports_socket(cool16, 'AM4').
supports_socket(cool16, 'LGA1700').
supports_socket(cool17, 'AM4').
supports_socket(cool17, 'AM5').
supports_socket(cool17, 'LGA1700').
supports_socket(cool17, 'LGA1851').
supports_socket(cool18, 'AM4').
supports_socket(cool18, 'AM5').
supports_socket(cool18, 'LGA1700').
supports_socket(cool18, 'LGA1851').
supports_socket(cool19, 'AM4').
supports_socket(cool19, 'AM5').
supports_socket(cool19, 'LGA1700').
supports_socket(cool19, 'LGA1851').
supports_socket(cool20, 'AM4').
supports_socket(cool20, 'AM5').
supports_socket(cool20, 'LGA1700').
supports_socket(cool20, 'LGA1851').
supports_socket(cool21, 'AM4').
supports_socket(cool21, 'AM5').
supports_socket(cool22, 'AM4').
supports_socket(cool22, 'AM5').
supports_socket(cool22, 'LGA1700').
supports_socket(cool22, 'LGA1851').
supports_socket(cool23, 'AM4').
supports_socket(cool23, 'AM5').
supports_socket(cool23, 'LGA1700').
supports_socket(cool23, 'LGA1851').
supports_socket(cool24, 'AM4').
supports_socket(cool24, 'AM5').
supports_socket(cool24, 'LGA1700').
supports_socket(cool24, 'LGA1851').
supports_socket(cool25, 'AM4').
supports_socket(cool25, 'AM5').
supports_socket(cool26, 'AM4').
supports_socket(cool26, 'AM5').
supports_socket(cool26, 'LGA1700').
supports_socket(cool26, 'LGA1851').
supports_socket(cool27, 'AM4').
supports_socket(cool27, 'AM5').
supports_socket(cool27, 'LGA1700').
supports_socket(cool27, 'LGA1851').
supports_socket(cool28, 'AM4').
supports_socket(cool28, 'AM5').
supports_socket(cool28, 'LGA1700').
supports_socket(cool28, 'LGA1851').
supports_socket(cool29, 'AM4').
supports_socket(cool29, 'AM5').
supports_socket(cool29, 'LGA1700').
supports_socket(cool29, 'LGA1851').
supports_socket(cool30, 'AM4').
supports_socket(cool30, 'AM5').
supports_socket(cool30, 'LGA1700').
supports_socket(cool30, 'LGA1851').

has_radiator(cool20, '120').
has_radiator(cool21, '120').
has_radiator(cool22, '240').
has_radiator(cool23, '240').
has_radiator(cool24, '280').
has_radiator(cool25, '280').
has_radiator(cool26, '360').
has_radiator(cool27, '360').
has_radiator(cool28, '360').
has_radiator(cool29, '420').
has_radiator(cool30, '420').

% ---------- Chipset support (data/chipset_support.csv) ----------
% supports(Chipset, CpuGeneration, NeedsBiosUpdate)

supports('X370', 'Zen', false).
supports('X370', 'Zen+', true).
supports('X370', 'Zen 2', true).
supports('X370', 'Zen 3', true).
supports('B350', 'Zen', false).
supports('B350', 'Zen+', true).
supports('B350', 'Zen 2', true).
supports('B350', 'Zen 3', true).
supports('A320', 'Zen', false).
supports('A320', 'Zen+', true).
supports('A320', 'Zen 3', true).
supports('X470', 'Zen', false).
supports('X470', 'Zen+', false).
supports('X470', 'Zen 2', true).
supports('X470', 'Zen 3', true).
supports('B450', 'Zen+', false).
supports('B450', 'Zen 2', true).
supports('B450', 'Zen 3', true).
supports('X570', 'Zen+', false).
supports('X570', 'Zen 2', false).
supports('X570', 'Zen 3', true).
supports('B550', 'Zen 2', false).
supports('B550', 'Zen 3', true).
supports('A520', 'Zen 2', false).
supports('A520', 'Zen 3', true).
supports('B650', 'Zen 4', false).
supports('B650', 'Zen 4 X3D', true).
supports('B650', 'Zen 5', true).
supports('B650E', 'Zen 4', false).
supports('B650E', 'Zen 4 X3D', true).
supports('B650E', 'Zen 5', true).
supports('X670', 'Zen 4', false).
supports('X670', 'Zen 4 X3D', true).
supports('X670', 'Zen 5', true).
supports('X670E', 'Zen 4', false).
supports('X670E', 'Zen 4 X3D', true).
supports('X670E', 'Zen 5', true).
supports('A620', 'Zen 4', false).
supports('A620', 'Zen 4 X3D', false).
supports('A620', 'Zen 5', true).
supports('B840', 'Zen 4', false).
supports('B840', 'Zen 4 X3D', false).
supports('B840', 'Zen 5', false).
supports('B850', 'Zen 4', false).
supports('B850', 'Zen 4 X3D', false).
supports('B850', 'Zen 5', false).
supports('X870', 'Zen 4', false).
supports('X870', 'Zen 4 X3D', false).
supports('X870', 'Zen 5', false).
supports('X870E', 'Zen 4', false).
supports('X870E', 'Zen 4 X3D', false).
supports('X870E', 'Zen 5', false).
supports('H610', 'Alder Lake', false).
supports('H610', 'Raptor Lake', true).
supports('H610', 'Raptor Lake Refresh', true).
supports('B660', 'Alder Lake', false).
supports('B660', 'Raptor Lake', true).
supports('B660', 'Raptor Lake Refresh', true).
supports('H670', 'Alder Lake', false).
supports('H670', 'Raptor Lake', true).
supports('H670', 'Raptor Lake Refresh', true).
supports('Q670', 'Alder Lake', false).
supports('Q670', 'Raptor Lake', true).
supports('Q670', 'Raptor Lake Refresh', true).
supports('Z690', 'Alder Lake', false).
supports('Z690', 'Raptor Lake', true).
supports('Z690', 'Raptor Lake Refresh', true).
supports('B760', 'Alder Lake', false).
supports('B760', 'Raptor Lake', true).
supports('B760', 'Raptor Lake Refresh', true).
supports('H770', 'Alder Lake', false).
supports('H770', 'Raptor Lake', true).
supports('H770', 'Raptor Lake Refresh', true).
supports('Z790', 'Alder Lake', false).
supports('Z790', 'Raptor Lake', true).
supports('Z790', 'Raptor Lake Refresh', true).
supports('H810', 'Arrow Lake', false).
supports('B860', 'Arrow Lake', false).
supports('Z890', 'Arrow Lake', false).

% ---------- M.2 slots (data/m2_slots.csv) ----------
% A slot is named slot(Motherboard, SlotName).

has_m2_slot(mb02, slot(mb02, 'M2_1')).
has_m2_slot(mb02, slot(mb02, 'M2_2')).
has_m2_slot(mb03, slot(mb03, 'M2_1')).
has_m2_slot(mb04, slot(mb04, 'M2_1')).
has_m2_slot(mb05, slot(mb05, 'M2_1')).
has_m2_slot(mb05, slot(mb05, 'M2_2')).
has_m2_slot(mb06, slot(mb06, 'M2_1')).
has_m2_slot(mb07, slot(mb07, 'M2_1')).
has_m2_slot(mb07, slot(mb07, 'M2_2')).
has_m2_slot(mb08, slot(mb08, 'M2A_SOCKET')).
has_m2_slot(mb08, slot(mb08, 'M2B_SOCKET')).
has_m2_slot(mb09, slot(mb09, 'M2_1')).
has_m2_slot(mb10, slot(mb10, 'M2_1')).
has_m2_slot(mb10, slot(mb10, 'M2_2')).
has_m2_slot(mb11, slot(mb11, 'M2_1')).
has_m2_slot(mb11, slot(mb11, 'M2_2')).
has_m2_slot(mb11, slot(mb11, 'M2_3')).
has_m2_slot(mb12, slot(mb12, 'M2_1')).
has_m2_slot(mb12, slot(mb12, 'M2_2')).
has_m2_slot(mb12, slot(mb12, 'M2_3')).
has_m2_slot(mb12, slot(mb12, 'M2_4')).
has_m2_slot(mb13, slot(mb13, 'M2_1')).
has_m2_slot(mb13, slot(mb13, 'M2_2')).
has_m2_slot(mb13, slot(mb13, 'M2_3')).
has_m2_slot(mb13, slot(mb13, 'M2_4')).
has_m2_slot(mb14, slot(mb14, 'M2_1')).
has_m2_slot(mb14, slot(mb14, 'M2_2')).
has_m2_slot(mb14, slot(mb14, 'M2_3')).
has_m2_slot(mb14, slot(mb14, 'M2_4')).
has_m2_slot(mb15, slot(mb15, 'M2_1')).
has_m2_slot(mb15, slot(mb15, 'M2_2')).
has_m2_slot(mb16, slot(mb16, 'M2_1')).
has_m2_slot(mb16, slot(mb16, 'M2_2')).
has_m2_slot(mb16, slot(mb16, 'M2_3')).
has_m2_slot(mb17, slot(mb17, 'M2_1')).
has_m2_slot(mb17, slot(mb17, 'M2_2')).
has_m2_slot(mb17, slot(mb17, 'M2_3')).
has_m2_slot(mb17, slot(mb17, 'M2_4')).
has_m2_slot(mb18, slot(mb18, 'M2_1')).
has_m2_slot(mb18, slot(mb18, 'M2_2')).
has_m2_slot(mb18, slot(mb18, 'M2_3')).
has_m2_slot(mb18, slot(mb18, 'M2_4')).
has_m2_slot(mb19, slot(mb19, 'M2_2')).
has_m2_slot(mb20, slot(mb20, 'M2_1')).
has_m2_slot(mb20, slot(mb20, 'M2_2')).
has_m2_slot(mb21, slot(mb21, 'M2_1')).
has_m2_slot(mb21, slot(mb21, 'M2_2')).
has_m2_slot(mb21, slot(mb21, 'M2_3')).
has_m2_slot(mb22, slot(mb22, 'M2_1')).
has_m2_slot(mb23, slot(mb23, 'M2_1')).
has_m2_slot(mb23, slot(mb23, 'M2_2')).
has_m2_slot(mb23, slot(mb23, 'M2_3')).
has_m2_slot(mb24, slot(mb24, 'M2_1')).
has_m2_slot(mb24, slot(mb24, 'M2_2')).
has_m2_slot(mb25, slot(mb25, 'M2_1')).
has_m2_slot(mb25, slot(mb25, 'M2_2')).
has_m2_slot(mb26, slot(mb26, 'M2_1')).
has_m2_slot(mb26, slot(mb26, 'M2_2')).
has_m2_slot(mb26, slot(mb26, 'M2_3')).
has_m2_slot(mb27, slot(mb27, 'M2_1')).
has_m2_slot(mb27, slot(mb27, 'M2_2')).
has_m2_slot(mb28, slot(mb28, 'M2_1')).
has_m2_slot(mb29, slot(mb29, 'M2_1')).
has_m2_slot(mb29, slot(mb29, 'M2_2')).
has_m2_slot(mb30, slot(mb30, 'M2_1')).
has_m2_slot(mb30, slot(mb30, 'M2_2')).
has_m2_slot(mb30, slot(mb30, 'M2_3')).
has_m2_slot(mb30, slot(mb30, 'M2_4')).

accepts_interface(slot(mb02, 'M2_1'), 'NVMe').
accepts_interface(slot(mb02, 'M2_2'), 'SATA').
accepts_interface(slot(mb03, 'M2_1'), 'NVMe').
accepts_interface(slot(mb03, 'M2_1'), 'SATA').
accepts_interface(slot(mb04, 'M2_1'), 'NVMe').
accepts_interface(slot(mb04, 'M2_1'), 'SATA').
accepts_interface(slot(mb05, 'M2_1'), 'NVMe').
accepts_interface(slot(mb05, 'M2_2'), 'NVMe').
accepts_interface(slot(mb05, 'M2_2'), 'SATA').
accepts_interface(slot(mb06, 'M2_1'), 'NVMe').
accepts_interface(slot(mb06, 'M2_1'), 'SATA').
accepts_interface(slot(mb07, 'M2_1'), 'NVMe').
accepts_interface(slot(mb07, 'M2_1'), 'SATA').
accepts_interface(slot(mb07, 'M2_2'), 'NVMe').
accepts_interface(slot(mb08, 'M2A_SOCKET'), 'NVMe').
accepts_interface(slot(mb08, 'M2A_SOCKET'), 'SATA').
accepts_interface(slot(mb08, 'M2B_SOCKET'), 'NVMe').
accepts_interface(slot(mb08, 'M2B_SOCKET'), 'SATA').
accepts_interface(slot(mb09, 'M2_1'), 'NVMe').
accepts_interface(slot(mb10, 'M2_1'), 'NVMe').
accepts_interface(slot(mb10, 'M2_2'), 'NVMe').
accepts_interface(slot(mb11, 'M2_1'), 'NVMe').
accepts_interface(slot(mb11, 'M2_2'), 'NVMe').
accepts_interface(slot(mb11, 'M2_2'), 'SATA').
accepts_interface(slot(mb11, 'M2_3'), 'NVMe').
accepts_interface(slot(mb12, 'M2_1'), 'NVMe').
accepts_interface(slot(mb12, 'M2_2'), 'NVMe').
accepts_interface(slot(mb12, 'M2_3'), 'NVMe').
accepts_interface(slot(mb12, 'M2_4'), 'NVMe').
accepts_interface(slot(mb13, 'M2_1'), 'NVMe').
accepts_interface(slot(mb13, 'M2_2'), 'NVMe').
accepts_interface(slot(mb13, 'M2_3'), 'NVMe').
accepts_interface(slot(mb13, 'M2_4'), 'NVMe').
accepts_interface(slot(mb14, 'M2_1'), 'NVMe').
accepts_interface(slot(mb14, 'M2_2'), 'NVMe').
accepts_interface(slot(mb14, 'M2_3'), 'NVMe').
accepts_interface(slot(mb14, 'M2_4'), 'NVMe').
accepts_interface(slot(mb15, 'M2_1'), 'NVMe').
accepts_interface(slot(mb15, 'M2_2'), 'NVMe').
accepts_interface(slot(mb16, 'M2_1'), 'NVMe').
accepts_interface(slot(mb16, 'M2_2'), 'NVMe').
accepts_interface(slot(mb16, 'M2_3'), 'NVMe').
accepts_interface(slot(mb17, 'M2_1'), 'NVMe').
accepts_interface(slot(mb17, 'M2_2'), 'NVMe').
accepts_interface(slot(mb17, 'M2_3'), 'NVMe').
accepts_interface(slot(mb17, 'M2_4'), 'NVMe').
accepts_interface(slot(mb18, 'M2_1'), 'NVMe').
accepts_interface(slot(mb18, 'M2_2'), 'NVMe').
accepts_interface(slot(mb18, 'M2_3'), 'NVMe').
accepts_interface(slot(mb18, 'M2_4'), 'NVMe').
accepts_interface(slot(mb19, 'M2_2'), 'NVMe').
accepts_interface(slot(mb19, 'M2_2'), 'SATA').
accepts_interface(slot(mb20, 'M2_1'), 'NVMe').
accepts_interface(slot(mb20, 'M2_2'), 'NVMe').
accepts_interface(slot(mb20, 'M2_2'), 'SATA').
accepts_interface(slot(mb21, 'M2_1'), 'NVMe').
accepts_interface(slot(mb21, 'M2_2'), 'NVMe').
accepts_interface(slot(mb21, 'M2_3'), 'NVMe').
accepts_interface(slot(mb21, 'M2_3'), 'SATA').
accepts_interface(slot(mb22, 'M2_1'), 'NVMe').
accepts_interface(slot(mb23, 'M2_1'), 'NVMe').
accepts_interface(slot(mb23, 'M2_2'), 'NVMe').
accepts_interface(slot(mb23, 'M2_3'), 'NVMe').
accepts_interface(slot(mb23, 'M2_3'), 'SATA').
accepts_interface(slot(mb24, 'M2_1'), 'NVMe').
accepts_interface(slot(mb24, 'M2_2'), 'NVMe').
accepts_interface(slot(mb24, 'M2_2'), 'SATA').
accepts_interface(slot(mb25, 'M2_1'), 'NVMe').
accepts_interface(slot(mb25, 'M2_2'), 'NVMe').
accepts_interface(slot(mb25, 'M2_2'), 'SATA').
accepts_interface(slot(mb26, 'M2_1'), 'NVMe').
accepts_interface(slot(mb26, 'M2_2'), 'NVMe').
accepts_interface(slot(mb26, 'M2_3'), 'NVMe').
accepts_interface(slot(mb26, 'M2_3'), 'SATA').
accepts_interface(slot(mb27, 'M2_1'), 'NVMe').
accepts_interface(slot(mb27, 'M2_2'), 'NVMe').
accepts_interface(slot(mb28, 'M2_1'), 'NVMe').
accepts_interface(slot(mb29, 'M2_1'), 'NVMe').
accepts_interface(slot(mb29, 'M2_2'), 'NVMe').
accepts_interface(slot(mb30, 'M2_1'), 'NVMe').
accepts_interface(slot(mb30, 'M2_2'), 'NVMe').
accepts_interface(slot(mb30, 'M2_3'), 'NVMe').
accepts_interface(slot(mb30, 'M2_4'), 'NVMe').
accepts_interface(slot(mb30, 'M2_4'), 'SATA').

accepts_size(slot(mb02, 'M2_1'), '2242').
accepts_size(slot(mb02, 'M2_1'), '2260').
accepts_size(slot(mb02, 'M2_1'), '2280').
accepts_size(slot(mb02, 'M2_2'), '2230').
accepts_size(slot(mb02, 'M2_2'), '2242').
accepts_size(slot(mb02, 'M2_2'), '2260').
accepts_size(slot(mb02, 'M2_2'), '2280').
accepts_size(slot(mb02, 'M2_2'), '22110').
accepts_size(slot(mb03, 'M2_1'), '2242').
accepts_size(slot(mb03, 'M2_1'), '2260').
accepts_size(slot(mb03, 'M2_1'), '2280').
accepts_size(slot(mb03, 'M2_1'), '22110').
accepts_size(slot(mb04, 'M2_1'), '2242').
accepts_size(slot(mb04, 'M2_1'), '2260').
accepts_size(slot(mb04, 'M2_1'), '2280').
accepts_size(slot(mb05, 'M2_1'), '2242').
accepts_size(slot(mb05, 'M2_1'), '2260').
accepts_size(slot(mb05, 'M2_1'), '2280').
accepts_size(slot(mb05, 'M2_1'), '22110').
accepts_size(slot(mb05, 'M2_2'), '2242').
accepts_size(slot(mb05, 'M2_2'), '2260').
accepts_size(slot(mb05, 'M2_2'), '2280').
accepts_size(slot(mb06, 'M2_1'), '2242').
accepts_size(slot(mb06, 'M2_1'), '2260').
accepts_size(slot(mb06, 'M2_1'), '2280').
accepts_size(slot(mb07, 'M2_1'), '2242').
accepts_size(slot(mb07, 'M2_1'), '2260').
accepts_size(slot(mb07, 'M2_1'), '2280').
accepts_size(slot(mb07, 'M2_2'), '2242').
accepts_size(slot(mb07, 'M2_2'), '2260').
accepts_size(slot(mb07, 'M2_2'), '2280').
accepts_size(slot(mb08, 'M2A_SOCKET'), '2242').
accepts_size(slot(mb08, 'M2A_SOCKET'), '2260').
accepts_size(slot(mb08, 'M2A_SOCKET'), '2280').
accepts_size(slot(mb08, 'M2A_SOCKET'), '22110').
accepts_size(slot(mb08, 'M2B_SOCKET'), '2242').
accepts_size(slot(mb08, 'M2B_SOCKET'), '2260').
accepts_size(slot(mb08, 'M2B_SOCKET'), '2280').
accepts_size(slot(mb08, 'M2B_SOCKET'), '22110').
accepts_size(slot(mb09, 'M2_1'), '2260').
accepts_size(slot(mb09, 'M2_1'), '2280').
accepts_size(slot(mb10, 'M2_1'), '2260').
accepts_size(slot(mb10, 'M2_1'), '2280').
accepts_size(slot(mb10, 'M2_2'), '2260').
accepts_size(slot(mb10, 'M2_2'), '2280').
accepts_size(slot(mb11, 'M2_1'), '2280').
accepts_size(slot(mb11, 'M2_2'), '2242').
accepts_size(slot(mb11, 'M2_2'), '2260').
accepts_size(slot(mb11, 'M2_2'), '2280').
accepts_size(slot(mb11, 'M2_3'), '2260').
accepts_size(slot(mb11, 'M2_3'), '2280').
accepts_size(slot(mb12, 'M2_1'), '2280').
accepts_size(slot(mb12, 'M2_1'), '22110').
accepts_size(slot(mb12, 'M2_2'), '2260').
accepts_size(slot(mb12, 'M2_2'), '2280').
accepts_size(slot(mb12, 'M2_3'), '2260').
accepts_size(slot(mb12, 'M2_3'), '2280').
accepts_size(slot(mb12, 'M2_4'), '2260').
accepts_size(slot(mb12, 'M2_4'), '2280').
accepts_size(slot(mb13, 'M2_1'), '2260').
accepts_size(slot(mb13, 'M2_1'), '2280').
accepts_size(slot(mb13, 'M2_2'), '2242').
accepts_size(slot(mb13, 'M2_2'), '2260').
accepts_size(slot(mb13, 'M2_2'), '2280').
accepts_size(slot(mb13, 'M2_3'), '2230').
accepts_size(slot(mb13, 'M2_3'), '2242').
accepts_size(slot(mb13, 'M2_3'), '2260').
accepts_size(slot(mb13, 'M2_3'), '2280').
accepts_size(slot(mb13, 'M2_4'), '2260').
accepts_size(slot(mb13, 'M2_4'), '2280').
accepts_size(slot(mb14, 'M2_1'), '2260').
accepts_size(slot(mb14, 'M2_1'), '2280').
accepts_size(slot(mb14, 'M2_2'), '2260').
accepts_size(slot(mb14, 'M2_2'), '2280').
accepts_size(slot(mb14, 'M2_3'), '2260').
accepts_size(slot(mb14, 'M2_3'), '2280').
accepts_size(slot(mb14, 'M2_4'), '2280').
accepts_size(slot(mb14, 'M2_4'), '22110').
accepts_size(slot(mb15, 'M2_1'), '2260').
accepts_size(slot(mb15, 'M2_1'), '2280').
accepts_size(slot(mb15, 'M2_2'), '2260').
accepts_size(slot(mb15, 'M2_2'), '2280').
accepts_size(slot(mb16, 'M2_1'), '2260').
accepts_size(slot(mb16, 'M2_1'), '2280').
accepts_size(slot(mb16, 'M2_2'), '2280').
accepts_size(slot(mb16, 'M2_2'), '22110').
accepts_size(slot(mb16, 'M2_3'), '2260').
accepts_size(slot(mb16, 'M2_3'), '2280').
accepts_size(slot(mb17, 'M2_1'), '2280').
accepts_size(slot(mb17, 'M2_1'), '22110').
accepts_size(slot(mb17, 'M2_2'), '2260').
accepts_size(slot(mb17, 'M2_2'), '2280').
accepts_size(slot(mb17, 'M2_3'), '2260').
accepts_size(slot(mb17, 'M2_3'), '2280').
accepts_size(slot(mb17, 'M2_4'), '2260').
accepts_size(slot(mb17, 'M2_4'), '2280').
accepts_size(slot(mb18, 'M2_1'), '2280').
accepts_size(slot(mb18, 'M2_1'), '22110').
accepts_size(slot(mb18, 'M2_2'), '2260').
accepts_size(slot(mb18, 'M2_2'), '2280').
accepts_size(slot(mb18, 'M2_3'), '2260').
accepts_size(slot(mb18, 'M2_3'), '2280').
accepts_size(slot(mb18, 'M2_4'), '2260').
accepts_size(slot(mb18, 'M2_4'), '2280').
accepts_size(slot(mb19, 'M2_2'), '2260').
accepts_size(slot(mb19, 'M2_2'), '2280').
accepts_size(slot(mb20, 'M2_1'), '2242').
accepts_size(slot(mb20, 'M2_1'), '2260').
accepts_size(slot(mb20, 'M2_1'), '2280').
accepts_size(slot(mb20, 'M2_2'), '2242').
accepts_size(slot(mb20, 'M2_2'), '2260').
accepts_size(slot(mb20, 'M2_2'), '2280').
accepts_size(slot(mb21, 'M2_1'), '2242').
accepts_size(slot(mb21, 'M2_1'), '2260').
accepts_size(slot(mb21, 'M2_1'), '2280').
accepts_size(slot(mb21, 'M2_1'), '22110').
accepts_size(slot(mb21, 'M2_2'), '2242').
accepts_size(slot(mb21, 'M2_2'), '2260').
accepts_size(slot(mb21, 'M2_2'), '2280').
accepts_size(slot(mb21, 'M2_3'), '2242').
accepts_size(slot(mb21, 'M2_3'), '2260').
accepts_size(slot(mb21, 'M2_3'), '2280').
accepts_size(slot(mb22, 'M2_1'), '2260').
accepts_size(slot(mb22, 'M2_1'), '2280').
accepts_size(slot(mb23, 'M2_1'), '2260').
accepts_size(slot(mb23, 'M2_1'), '2280').
accepts_size(slot(mb23, 'M2_2'), '2242').
accepts_size(slot(mb23, 'M2_2'), '2260').
accepts_size(slot(mb23, 'M2_2'), '2280').
accepts_size(slot(mb23, 'M2_3'), '2260').
accepts_size(slot(mb23, 'M2_3'), '2280').
accepts_size(slot(mb23, 'M2_3'), '22110').
accepts_size(slot(mb24, 'M2_1'), '2242').
accepts_size(slot(mb24, 'M2_1'), '2260').
accepts_size(slot(mb24, 'M2_1'), '2280').
accepts_size(slot(mb24, 'M2_2'), '2242').
accepts_size(slot(mb24, 'M2_2'), '2260').
accepts_size(slot(mb24, 'M2_2'), '2280').
accepts_size(slot(mb25, 'M2_1'), '2242').
accepts_size(slot(mb25, 'M2_1'), '2260').
accepts_size(slot(mb25, 'M2_1'), '2280').
accepts_size(slot(mb25, 'M2_2'), '2242').
accepts_size(slot(mb25, 'M2_2'), '2260').
accepts_size(slot(mb25, 'M2_2'), '2280').
accepts_size(slot(mb26, 'M2_1'), '2242').
accepts_size(slot(mb26, 'M2_1'), '2260').
accepts_size(slot(mb26, 'M2_1'), '2280').
accepts_size(slot(mb26, 'M2_2'), '2242').
accepts_size(slot(mb26, 'M2_2'), '2260').
accepts_size(slot(mb26, 'M2_2'), '2280').
accepts_size(slot(mb26, 'M2_2'), '22110').
accepts_size(slot(mb26, 'M2_3'), '2242').
accepts_size(slot(mb26, 'M2_3'), '2260').
accepts_size(slot(mb26, 'M2_3'), '2280').
accepts_size(slot(mb27, 'M2_1'), '2280').
accepts_size(slot(mb27, 'M2_2'), '2280').
accepts_size(slot(mb28, 'M2_1'), '2260').
accepts_size(slot(mb28, 'M2_1'), '2280').
accepts_size(slot(mb29, 'M2_1'), '2280').
accepts_size(slot(mb29, 'M2_2'), '2280').
accepts_size(slot(mb30, 'M2_1'), '2280').
accepts_size(slot(mb30, 'M2_2'), '2280').
accepts_size(slot(mb30, 'M2_3'), '2280').
accepts_size(slot(mb30, 'M2_4'), '2230').
accepts_size(slot(mb30, 'M2_4'), '2242').
accepts_size(slot(mb30, 'M2_4'), '2260').
accepts_size(slot(mb30, 'M2_4'), '2280').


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

