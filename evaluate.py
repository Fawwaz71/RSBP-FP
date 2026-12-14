"""Run the proposal's worked examples. Usage: python evaluate.py [--offline]"""
import sys, graph, rules

kg = rules.KG(graph.build() if "--offline" in sys.argv else graph.pull())
C, M, R, G, P, K, D, A = ("CPU:cpu", "Motherboard:mb", "RAM:ram", "GPU:gpu",
                          "PSU:psu", "Case:case", "SSD:ssd", "Cooler:cool")
c = lambda prefix, n: f"{prefix}{n:03d}"
r5, i12, i13 = c(C, 1), c(C, 3), c(C, 4)
b550, b660, b760d5 = c(M, 1), c(M, 3), c(M, 5)
q300, node304 = c(K, 1), c(K, 3)

CASES = [  # build, check under test, expected
    ({"CPU": r5, "Motherboard": b550}, "CPU socket", "fail"),
    ({"Motherboard": b550, "RAM": [c(R, 1)]}, "Memory type", "ok"),
    ({"CPU": i12, "Motherboard": b660}, "BIOS support", "ok"),
    ({"CPU": i13, "Motherboard": b660}, "BIOS support", "warning"),
    ({"CPU": i13, "Motherboard": b760d5}, "BIOS support", "ok"),
    ({"Motherboard": b550, "RAM": [c(R, 1), c(R, 1)]}, "RAM kits", "warning"),
    ({"CPU": r5, "GPU": c(G, 1), "PSU": c(P, 1)}, "Power", "ok"),
    ({"CPU": r5, "GPU": c(G, 1), "PSU": c(P, 1)}, "GPU plugs", "ok"),
    ({"CPU": r5, "GPU": c(G, 1), "PSU": c(P, 3)}, "Power", "warning"),
    ({"CPU": r5, "GPU": c(G, 1), "PSU": c(P, 3)}, "GPU plugs", "fail"),
    ({"Motherboard": b550, "SSD": [c(D, 1), c(D, 2)]}, "M.2 slots", "ok"),
    ({"Motherboard": b550, "SSD": [c(D, 2), c(D, 2)]}, "M.2 slots", "fail"),
    ({"Motherboard": b550, "SSD": [c(D, 3)]}, "M.2 slots", "fail"),
    ({"Cooler": c(A, 1), "Case": q300}, "Cooler height", "ok"),
    ({"Cooler": c(A, 2), "Case": q300}, "Cooler height", "fail"),
    ({"Cooler": c(A, 3), "CPU": i13}, "Cooler socket", "fail"),
    ({"Cooler": c(A, 4), "Case": q300}, "Radiator", "fail"),
    ({"GPU": c(G, 1), "Case": node304}, "GPU thickness", "ok"),
    ({"GPU": c(G, 2), "Case": node304}, "GPU thickness", "fail"),
    ({"GPU": c(G, 1), "Case": node304}, "GPU length", "warning"),
]

passed, base = 0, []
for i, (build, name, expected) in enumerate(CASES, 1):
    got = next((s for n, s, _ in rules.check(kg, build) if n == name), "missing")
    passed += got == expected
    base.append((rules.baseline(kg, build), expected))
    print(f"{i:2} {name:15} expected {expected:8} got {got:8} {'PASS' if got == expected else 'FAIL'}")

def report(title, pairs):
    tp = sum(g == e == "fail" for g, e in pairs)
    pred, real = sum(g == "fail" for g, _ in pairs), sum(e == "fail" for _, e in pairs)
    acc = sum(g == e for g, e in pairs) / len(pairs)
    print(f"{title}: accuracy {acc:.0%}, fail precision {tp/pred if pred else 0:.0%}, recall {tp/real:.0%}")

got = [(next(s for n, s, _ in rules.check(kg, b) if n == name), e) for b, name, e in CASES]
print(f"\n{passed}/{len(CASES)} passed")
report("Knowledge graph", got)
report("Socket-only baseline", base)
