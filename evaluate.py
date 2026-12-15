"""Run the proposal's worked examples (v12, Sections 4.1-4.9). Usage: python evaluate.py [--offline]"""
import sys, graph, rules

kg = rules.KG(graph.build() if "--offline" in sys.argv else graph.pull())

def P(label, name, chipset=None):
    """uid of the part with this exact name (and GPU chip)."""
    hits = [u for u, (l, p) in kg.nodes.items() if l == label and p.get("name") == name
            and (chipset is None or p.get("chipset") == chipset)]
    assert len(hits) == 1, (label, name, hits)
    return hits[0]

R76, R56 = P("CPU", "AMD Ryzen 5 7600"), P("CPU", "AMD Ryzen 5 5600")
I12, I13, X3D = P("CPU", "Intel Core i5-12400F"), P("CPU", "Intel Core i5-13400F"), P("CPU", "AMD Ryzen 7 7800X3D")
B550, B650 = P("Motherboard", "MSI B550M PRO-VDH WIFI"), P("Motherboard", "MSI PRO B650M-A WIFI")
B660 = P("Motherboard", "MSI PRO B660M-A DDR4")
D4, D5 = P("Motherboard", "MSI PRO B760M-A WIFI DDR4"), P("Motherboard", "MSI PRO B760M-A WIFI")
A520, A620 = P("Motherboard", "MSI A520M-A PRO"), P("Motherboard", "MSI PRO A620M-E")
LPX = P("RAM", "Corsair Vengeance LPX 16 GB (2 x 8 GB) DDR4-3200")
VEN = P("RAM", "Corsair Vengeance 32 GB (2 x 16 GB) DDR5-6000")
LPX32 = P("RAM", "Corsair Vengeance LPX 32 GB (4 x 8 GB) DDR4-3200")
VEN128 = P("RAM", "Corsair Vengeance 128 GB (2 x 64 GB) DDR5-6400")
Q300, K4000, N304 = (P("Case", n) for n in ("Cooler Master MasterBox Q300L", "Corsair 4000D Airflow", "Fractal Design Node 304"))
A650, A750, W500, N400 = (P("PSU", n) for n in ("MSI MAG A650BN", "MSI MAG A750BN PCIE5", "EVGA 500 W1", "EVGA 400 N1"))
APEX, HX = P("PSU", "Apex SL-275TFX"), P("PSU", "Corsair HX1500i (2025)")
V4070S = P("GPU", "MSI VENTUS 3X OC", "GeForce RTX 4070 SUPER")
V4070TiS = P("GPU", "MSI VENTUS 3X OC", "GeForce RTX 4070 Ti SUPER")
FE4080, MERC = P("GPU", "NVIDIA Founders Edition", "GeForce RTX 4080"), P("GPU", "XFX Mercury OC RGB V2")
EVO, MX, MIC = P("SSD", "Samsung 970 Evo Plus 1000 GB"), P("SSD", "Crucial MX500 1000 GB"), P("SSD", "Micron 7400 PRO 1920 GB")
PA, NHD15 = P("Cooler", "Thermalright Peerless Assassin 120 SE"), P("Cooler", "Noctua NH-D15")
WR, LF360 = P("Cooler", "AMD Wraith Prism"), P("Cooler", "ARCTIC Liquid Freezer III Pro 360")

CASES = [  # (proposal place, build, check under test, expected)
    ("Ex1", dict(CPU=R76, Motherboard=B550), "CPU socket", "fail"),
    ("Ex1", dict(Motherboard=B550, RAM=[LPX]), "Memory type", "ok"),
    ("Ex1", dict(Motherboard=B550, Case=Q300), "Motherboard size", "ok"),
    ("Ex1", dict(PSU=A650, Case=Q300), "PSU size", "ok"),
    ("Ex2", dict(CPU=I12, Motherboard=B550, RAM=[VEN]), "Memory type", "fail"),
    ("Ex2", dict(CPU=I12, Motherboard=B650, RAM=[VEN]), "Memory type", "ok"),
    ("Ex2", dict(CPU=I12, Motherboard=D4, RAM=[VEN]), "CPU socket", "ok"),
    ("Ex2", dict(CPU=I12, Motherboard=D4, RAM=[VEN]), "Memory type", "fail"),
    ("Ex2", dict(CPU=I12, Motherboard=D5, RAM=[VEN]), "Memory type", "ok"),
    ("4.1 PSU size", dict(PSU=APEX, Case=Q300), "PSU size", "fail"),
    ("4.2 GPU length", dict(GPU=V4070S, Case=Q300), "GPU length", "ok"),
    ("3c edge", dict(GPU=MERC, Case=Q300), "GPU length", "ok"),
    ("4.2 power", dict(CPU=R76, GPU=V4070S, PSU=APEX), "Power", "fail"),
    ("4.2 power", dict(CPU=R76, GPU=V4070S, PSU=W500), "Power", "warning"),
    ("4.2 power", dict(CPU=R76, GPU=V4070S, PSU=A650), "Power", "ok"),
    ("Ex3", dict(CPU=I12, Motherboard=B660), "BIOS support", "ok"),
    ("Ex3", dict(CPU=I13, Motherboard=B660), "BIOS support", "warning"),
    ("Ex3", dict(CPU=I13, Motherboard=D5), "BIOS support", "warning"),
    ("4.4 X3D", dict(CPU=X3D, Motherboard=B650), "BIOS support", "warning"),
    ("4.3 swap", dict(CPU=R56, Motherboard=B550), "BIOS support", "warning"),
    ("Ex4", dict(Motherboard=B550, RAM=[LPX]), "RAM slots", "ok"),
    ("Ex4", dict(Motherboard=B550, RAM=[LPX]), "RAM capacity", "ok"),
    ("Ex4", dict(Motherboard=B550, RAM=[LPX, LPX]), "RAM kits", "warning"),
    ("Ex4", dict(Motherboard=B550, RAM=[LPX, LPX]), "RAM slots", "ok"),
    ("Ex4", dict(Motherboard=A520, RAM=[LPX32]), "RAM slots", "fail"),
    ("Ex4", dict(Motherboard=A620, RAM=[VEN128]), "RAM capacity", "fail"),
    ("Ex4", dict(Motherboard=A620, RAM=[VEN128]), "RAM slots", "ok"),
    ("Ex5", dict(Motherboard=B550, SSD=[EVO]), "M.2 slots", "ok"),
    ("Ex5", dict(Motherboard=B550, SSD=[MX]), "M.2 slots", "ok"),
    ("Ex5", dict(Motherboard=B550, SSD=[MIC]), "M.2 slots", "fail"),
    ("Ex6", dict(Motherboard=B550, SSD=[EVO, MX]), "M.2 slots", "ok"),
    ("Ex6", dict(Motherboard=B550, SSD=[MX, MX]), "M.2 slots", "fail"),
    ("Ex6", dict(Motherboard=B550, SSD=[EVO, EVO, EVO]), "M.2 slots", "fail"),
    ("Ex7", dict(Cooler=PA, CPU=R76), "Cooler socket", "ok"),
    ("Ex7", dict(Cooler=PA, Case=Q300), "Cooler height", "ok"),
    ("Ex7", dict(Cooler=NHD15, Case=Q300), "Cooler height", "fail"),
    ("Ex7", dict(Cooler=WR, CPU=I13), "Cooler socket", "fail"),
    ("Ex7", dict(Cooler=LF360, Case=Q300), "Radiator", "fail"),
    ("Ex8", dict(CPU=R76, GPU=V4070S, PSU=A750), "GPU plugs", "ok"),
    ("Ex8", dict(CPU=R76, GPU=V4070S, PSU=A650), "GPU plugs", "ok"),
    ("Ex8", dict(CPU=R76, GPU=V4070S, PSU=N400), "GPU plugs", "fail"),
    ("Ex8", dict(CPU=R76, GPU=FE4080, PSU=A750), "GPU plugs", "fail"),
    ("Ex8", dict(CPU=R76, GPU=V4070S, PSU=A750), "Power", "ok"),
    ("Ex8", dict(CPU=R76, GPU=V4070S, PSU=N400), "Power", "warning"),
    ("Ex8", dict(CPU=R76, GPU=FE4080, PSU=A750), "Power", "ok"),
    ("Ex9", dict(PSU=A650, Case=Q300), "PSU length", "ok"),
    ("Ex9", dict(PSU=HX, Case=Q300), "PSU length", "fail"),
    ("Ex9", dict(PSU=HX, Case=K4000), "PSU length", "warning"),
    ("Ex9", dict(GPU=V4070S, Case=N304), "GPU thickness", "ok"),
    ("Ex9", dict(GPU=V4070TiS, Case=N304), "GPU thickness", "fail"),
    ("Ex9", dict(GPU=V4070TiS, Case=Q300), "GPU thickness", "ok"),
    ("Ex9", dict(GPU=V4070S, Case=N304), "GPU length", "warning"),
    ("Ex9", dict(GPU=V4070TiS, Case=N304), "GPU length", "warning"),
]

passed, base = 0, []
for i, (place, build, name, expected) in enumerate(CASES, 1):
    res = [r for r in rules.check(kg, build) if r[0] == name]
    got, why = (res[0][1], res[0][2]) if res else ("missing", "")
    passed += got == expected
    base.append((rules.baseline(kg, build), expected))
    print(f"{i:2} {place:14} {name:15} expected {expected:8} got {got:8} {'PASS' if got == expected else 'FAIL'}  {why}")

def report(title, pairs):
    tp = sum(g == e == "fail" for g, e in pairs)
    pred, real = sum(g == "fail" for g, _ in pairs), sum(e == "fail" for _, e in pairs)
    acc = sum(g == e for g, e in pairs) / len(pairs)
    print(f"{title}: accuracy {acc:.0%}, fail precision {tp/pred if pred else 0:.0%}, recall {tp/real:.0%}")

got = [(next(s for n, s, _ in rules.check(kg, b) if n == name), e) for _, b, name, e in CASES]
print(f"\n{passed}/{len(CASES)} passed")
report("Knowledge graph", got)
report("Socket-only baseline", base)
