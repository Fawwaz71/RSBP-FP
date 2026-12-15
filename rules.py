"""Reasoning: rules that traverse the knowledge graph. 'unknown' means data is missing."""
from itertools import permutations

SINGLE = ["CPU", "Motherboard", "GPU", "PSU", "Case", "Cooler"]
MULTI = ["RAM", "SSD"]
RANK = {"ok": 0, "warning": 1, "unknown": 2, "fail": 3}

class KG:
    def __init__(self, graph):
        self.nodes, self.edges = graph
        self.out = {}
        for (a, rel, b) in self.edges:
            self.out.setdefault((a, rel), set()).add(b)

    def to(self, uid, rel):
        return self.out.get((uid, rel), set())

    def names(self, ids):
        return ", ".join(sorted(self.nodes[i][1]["name"] for i in ids))

    def num(self, uid, key):
        v = self.nodes[uid][1].get(key)
        return None if v in (None, "") else float(v)

    def label(self, uid):
        p = self.nodes[uid][1]
        extra = f' ({p["chipset"]})' if self.nodes[uid][0] == "GPU" else ""
        return p["name"] + extra

    def parts(self, kind):
        return sorted(u for u, (l, _) in self.nodes.items() if l == kind)

def check(kg, build):
    """build = {"CPU": uid, ..., "RAM": [uid], "SSD": [uid]} -> [(check, status, reason)]"""
    out = []
    add = lambda *r: out.append(r)
    cpu, mb, gpu, psu, case, cooler = (build.get(k) for k in SINGLE)
    rams, ssds = build.get("RAM", []), build.get("SSD", [])
    num, to = kg.num, kg.to

    def shared(title, a, ra, b, rb):
        x, y = to(a, ra), to(b, rb)
        if not x or not y:
            return add(title, "unknown", "value not collected yet")
        add(title, "ok" if x & y else "fail",
            f"{kg.names(x)} {'matches' if x & y else 'does not fit'} {kg.names(y)}")

    def limit(title, value, maximum, removed=None, what=None):
        if value is not None and maximum is not None and value <= maximum:
            add(title, "ok", f"{value:g} mm within {maximum:g} mm")
        elif value is not None and removed is not None and value <= removed:
            add(title, "warning", f"fits only after removing {what}")
        elif value is None or (maximum is None and removed is None):
            add(title, "unknown", "size not collected yet")
        else:
            add(title, "fail", f"{value:g} mm exceeds {max(v for v in (maximum, removed) if v is not None):g} mm")

    if cpu and mb:
        shared("CPU socket", cpu, "USES_SOCKET", mb, "HAS_SOCKET")
        chips, gens = to(mb, "HAS_CHIPSET"), to(cpu, "OF_GENERATION")
        links = [(c, g) for c in chips for g in gens if (c, "SUPPORTS", g) in kg.edges]
        if links:
            bios = kg.edges[(links[0][0], "SUPPORTS", links[0][1])]["needsBiosUpdate"]
            add("BIOS support", "warning" if bios else "ok",
                "may need a BIOS update" if bios else "supported")
        elif any(to(c, "SUPPORTS") for c in chips) and gens:
            add("BIOS support", "fail", f"{kg.names(chips)} does not support {kg.names(gens)}")
        else:
            add("BIOS support", "unknown", "chipset support not collected yet")
    for r in rams:
        if mb:
            shared("Memory type", r, "IS_TYPE", mb, "SUPPORTS_MEMORY")
    if mb and rams:
        sticks = sum(int(num(r, "sticks")) for r in rams)
        size = sum(int(num(r, "sticks") * num(r, "stickSize")) for r in rams)
        for title, used, key, unit in (("RAM slots", sticks, "memorySlots", "sticks"),
                                       ("RAM capacity", size, "maxMemory", "GB")):
            m = num(mb, key)
            add(title, "unknown" if m is None else "ok" if used <= m else "fail",
                f"{used} {unit}, board takes {m:g}" if m is not None else "board limit missing")
        if len(rams) > 1:
            add("RAM kits", "warning", "separate kits are not validated to run together")
    if case and mb:
        shared("Motherboard size", mb, "HAS_FORM_FACTOR", case, "FITS_FORM_FACTOR")
    if case and psu:
        shared("PSU size", psu, "HAS_PSU_FORM_FACTOR", case, "FITS_PSU")
        limit("PSU length", num(psu, "length"), num(case, "maxPsuLength"),
              num(case, "maxPsuLengthRemoved"), kg.nodes[case][1].get("psuRemovablePart"))
    if case and gpu:
        limit("GPU length", num(gpu, "length"), num(case, "maxGpuLength"),
              num(case, "maxGpuLengthRemoved"), kg.nodes[case][1].get("gpuRemovablePart"))
        limit("GPU thickness", num(gpu, "thickness"), num(case, "maxGpuThickness"))
    if cooler and cpu:
        shared("Cooler socket", cpu, "USES_SOCKET", cooler, "SUPPORTS_SOCKET")
    if cooler and case:
        if kg.nodes[cooler][1].get("type") == "liquid":
            if to(cooler, "HAS_RADIATOR") and not to(case, "FITS_RADIATOR"):
                add("Radiator", "fail", f"{kg.names(to(cooler, 'HAS_RADIATOR'))} mm radiator; the case holds no radiator")
            else:
                shared("Radiator", cooler, "HAS_RADIATOR", case, "FITS_RADIATOR")
        else:
            limit("Cooler height", num(cooler, "height"), num(case, "maxCoolerHeight"))
    if cpu and gpu and psu:
        vals = num(cpu, "tdp"), num(gpu, "power"), num(gpu, "requiredSystemPower"), num(psu, "wattage")
        if None in vals:
            add("Power", "unknown", "power figures not collected yet")
        else:
            t, g, need, have = vals
            status = "fail" if have < t + g else "warning" if have < need else "ok"
            add("Power", status, f"PSU {have:g} W; CPU + GPU {t+g:g} W; GPU maker asks {need:g} W")
    if gpu and psu:
        add("GPU plugs", *plugs(kg, gpu, psu))
    if mb and ssds:
        add("M.2 slots", *m2(kg, mb, ssds))
    return out

def plugs(kg, gpu, psu):
    s6, s8, s16 = (kg.num(gpu, f"sockets{n}pin") for n in (6, 8, 16))
    p6, p8, p16 = (kg.num(psu, f"plugs{n}pin") for n in (6, 8, 16))
    unknown = ("unknown", "plug data not collected yet")
    if s16:  # blank 6/8-pin sockets on a 16-pin card count as zero
        need, adapter = kg.num(gpu, "min16pinWatts"), kg.num(gpu, "adapter8pin")
        watts = kg.num(psu, "watts16pin") or 0
        if p16 and need and watts >= need:
            return "ok", f"straight: 16-pin cable gives {watts:g} W, card needs {need:g} W"
        if p8 is None or adapter is None:
            return unknown
        cable = f"16-pin cable gives {watts:g} W, card needs {need:g} W; " if p16 else "no 16-pin plug; "
        return ("ok" if p8 >= adapter else "fail",
                cable + (f"OK through the adapter: needs {adapter:g} 8-pin plugs, PSU has {p8:g}" if p8 >= adapter
                         else f"the adapter needs {adapter:g} 8-pin plugs, the PSU has {p8:g}"))
    if None in (s6, s8, p6, p8):
        return unknown
    ok = p8 >= s8 and p8 - s8 + p6 >= s6
    return "ok" if ok else "fail", f"card needs {s8:g}x8-pin and {s6:g}x6-pin, PSU has {p8:g} and {p6:g}"

def m2(kg, mb, ssds):
    slots = sorted(kg.to(mb, "HAS_M2_SLOT"))
    if not slots:
        return "fail", "the motherboard has no M.2 slot"
    for chosen in permutations(slots, len(ssds)):
        if all(kg.to(d, "USES_INTERFACE") & kg.to(s, "ACCEPTS_INTERFACE") and
               kg.to(d, "HAS_SIZE") & kg.to(s, "ACCEPTS_SIZE") for d, s in zip(ssds, chosen)):
            return "ok", "; ".join(f'{kg.label(d)} in {kg.nodes[s][1]["name"]}' for d, s in zip(ssds, chosen))
    for d in ssds:
        if not any(kg.to(d, "USES_INTERFACE") & kg.to(s, "ACCEPTS_INTERFACE") and
                   kg.to(d, "HAS_SIZE") & kg.to(s, "ACCEPTS_SIZE") for s in slots):
            return "fail", (f"no M.2 slot on this board takes {kg.label(d)} "
                            f"({kg.names(kg.to(d, 'USES_INTERFACE'))}, {kg.names(kg.to(d, 'HAS_SIZE'))})")
    return "fail", "the SSDs cannot each get their own M.2 slot"

def verdict(results):
    return max((r[1] for r in results), key=RANK.get, default="ok")

def baseline(kg, build):
    cpu, mb = build.get("CPU"), build.get("Motherboard")
    if cpu and mb and not kg.to(cpu, "USES_SOCKET") & kg.to(mb, "HAS_SOCKET"):
        return "fail"
    return "ok"

def replacements(kg, build):
    """Single-part swaps that leave no failed and no unknown check."""
    found = []
    for kind in SINGLE + MULTI:
        current = build.get(kind)
        for i, old in enumerate(current if kind in MULTI and current else [current]):
            if not old:
                continue
            for new in kg.parts(kind):
                if new == old:
                    continue
                trial = dict(build)
                trial[kind] = current[:i] + [new] + current[i+1:] if kind in MULTI else new
                v = verdict(check(kg, trial))
                if v in ("ok", "warning"):
                    found.append((kind, kg.label(old), kg.label(new), v))
    return found
