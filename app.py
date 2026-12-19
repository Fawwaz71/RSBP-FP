import os
import re
import shutil
import subprocess
import sys
import tkinter as tk
from pathlib import Path
from tkinter import ttk, messagebox

PROLOG = Path(__file__).parent / "prolog"

SINGLE = ["cpu", "motherboard", "gpu", "psu", "case", "cooler"]
TITLE = {"cpu": "CPU", "motherboard": "Motherboard", "gpu": "GPU", "psu": "PSU",
         "case": "Case", "cooler": "Cooler", "ram": "RAM", "ssd": "SSD"}


def find_swipl_home():
    if os.environ.get("SWI_HOME_DIR"):
        return
    exe = shutil.which("swipl")
    if exe is None and sys.platform == "win32":
        reg = subprocess.run(["reg", "query", r"HKEY_LOCAL_MACHINE\Software\SWI\Prolog", "/v", "home"],
                             capture_output=True, text=True).stdout
        found = re.search(r"home\s+REG_SZ\s+(.*)", reg)
        if found:
            exe = os.path.join(found.group(1).strip(), "bin", "swipl.exe")
    if exe is None or not os.path.exists(exe):
        return
    out = subprocess.run([exe, "--dump-runtime-variables=sh"], capture_output=True, text=True).stdout
    home = re.search(r'^PLBASE="(.*)";', out, re.M)
    if home:
        os.environ["SWI_HOME_DIR"] = home.group(1)


def load_kb():
    find_swipl_home()
    import janus_swi as janus
    for f in ("facts.pl", "rules.pl"):
        janus.consult((PROLOG / f).as_posix())
    rows = janus.query_once("findall([_T, _P, _L], part_label(_T, _P, _L), All)")["All"]
    parts, label = {}, {}
    for kind, part, name in rows:
        parts.setdefault(kind, []).append(part)
        label[part] = name
    return janus, parts, label


def build_text(build):
    q = lambda a: "'" + a.replace("\\", "\\\\").replace("'", "\\'") + "'"
    items = []
    for kind, value in build.items():
        if isinstance(value, list):
            if value:
                items.append(f"{kind}-[{', '.join(q(v) for v in value)}]")
        elif value:
            items.append(f"{kind}-{q(value)}")
    return "[" + ", ".join(items) + "]"


def ask(goal, build):
    return janus.query_once(f"term_string(_B, BT), {goal}", {"BT": build_text(build)})


ICONS = {
    "ok": "Compatible",
    "warning": "Warning",
    "unknown": "Unknown",
    "fail": "Incompatible",
}

SHORT_ICONS = {
    "ok": "OK",
    "warning": "Warning",
    "unknown": "Unknown",
    "fail": "Fail",
}


COLORS = {"ok": ("#dcfce7", "#166534"), "warning": ("#fef3c7", "#92400e"),
          "unknown": ("#e2e8f0", "#334155"), "fail": ("#fee2e2", "#991b1b")}
SLOTS = [(k, TITLE[k], False) for k in SINGLE] + \
        [("ram", f"RAM Kit {i}", True) for i in (1, 2)] + \
        [("ssd", f"SSD Drive {i}", True) for i in (1, 2)]
HINT = "Select at least two related parts (such as a CPU and a motherboard)."


class App(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("PC Compatibility")
        self.geometry("1100x680")
        style = ttk.Style(self)
        style.theme_use("clam")
        style.configure("Treeview", rowheight=26)
        self.results, self.swap_rows, self.slots = [], [], []
        self._build_ui()
        self.load()

    def _build_ui(self):
        left = ttk.Frame(self, padding=12)
        left.pack(side="left", fill="y")
        ttk.Button(left, text="Clear Build", command=self.clear).grid(row=0, column=0, sticky="ew")
        ttk.Button(left, text="Reload KB", command=self.load).grid(row=0, column=1, sticky="ew")
        for r, (kind, label, multi) in enumerate(SLOTS, start=1):
            ttk.Label(left, text=label).grid(row=r, column=0, sticky="w", pady=3)
            cb = ttk.Combobox(left, state="readonly", width=32)
            cb.grid(row=r, column=1, pady=3)
            cb.bind("<<ComboboxSelected>>", lambda _: self.evaluate())
            self.slots.append((kind, multi, cb))

        right = ttk.Frame(self, padding=12)
        right.pack(side="left", fill="both", expand=True)
        self.banner = tk.Label(right, anchor="w", justify="left", padx=12, pady=10,
                               font=("Segoe UI", 10, "bold"))
        self.banner.pack(fill="x", pady=(0, 8))
        tabs = ttk.Notebook(right)
        tabs.pack(fill="both", expand=True)

        checks = ttk.Frame(tabs, padding=6)
        tabs.add(checks, text="Rule Checks")
        self.filter = tk.StringVar(value="All")
        bar = ttk.Frame(checks)
        bar.pack(fill="x")
        for name in ("All", "Issues Only", "Passed Only"):
            ttk.Radiobutton(bar, text=name, value=name, variable=self.filter,
                            command=self.show_checks).pack(side="left", padx=(0, 10))
        self.checks = self._tree(checks, {"Rule / Check": 180, "Status": 90, "Explanation": 420})
        self.detail = ttk.Label(checks, wraplength=640)
        self.detail.pack(fill="x", pady=4)
        self.checks.bind("<<TreeviewSelect>>", lambda _: self.detail.config(
            text=self.checks.item(self.checks.focus(), "values")[2] if self.checks.focus() else ""))

        swaps = ttk.Frame(tabs, padding=6)
        tabs.add(swaps, text="Replacement Finder")
        self.swap_note = ttk.Label(swaps)
        self.swap_note.pack(fill="x")
        self.swaps = self._tree(swaps, {"Category": 100, "Current Part": 220,
                                        "Suggested Replacement": 220, "New Verdict": 100})
        self.swaps.bind("<Double-1>", self.apply_swap)

    def _tree(self, parent, cols):
        tree = ttk.Treeview(parent, columns=list(cols), show="headings")
        for name, width in cols.items():
            tree.heading(name, text=name)
            tree.column(name, width=width, anchor="w")
        for tag, (bg, fg) in COLORS.items():
            tree.tag_configure(tag, background=bg, foreground=fg)
        tree.pack(fill="both", expand=True, pady=4)
        return tree

    def set_banner(self, text, status="unknown"):
        bg, fg = COLORS[status]
        self.banner.config(text=text, bg=bg, fg=fg)

    def load(self):
        old = [self.part(s) for s in self.slots]
        try:
            self.janus, self.parts, self.label = load_kb()
        except Exception as e:
            messagebox.showerror("Prolog Error", f"Cannot load the knowledge base ({e!r}).\n"
                                 "Install SWI-Prolog and janus-swi, and check the prolog folder.")
            self.set_banner("Knowledge base not loaded.", "fail")
            return
        for (kind, _, cb), uid in zip(self.slots, old):
            ids = self.parts.get(kind, [])
            cb["values"] = ["— Select —"] + [self.label[u] for u in ids]
            cb.current(ids.index(uid) + 1 if uid in ids else 0)
        self.evaluate()

    def part(self, slot):
        kind, _, cb = slot
        i = cb.current()
        return self.parts[kind][i - 1] if i > 0 else None

    def clear(self):
        for _, _, cb in self.slots:
            if cb["values"]:
                cb.current(0)
        if hasattr(self, "janus"):
            self.evaluate()

    def build(self):
        build = {}
        for slot in self.slots:
            kind, multi, _ = slot
            uid = self.part(slot)
            if not multi:
                build[kind] = uid
            else:
                build.setdefault(kind, [])
                if uid:
                    build[kind].append(uid)
        return build

    def ask(self, goal, build):
        return self.janus.query_once(f"term_string(_B, BT), {goal}", {"BT": build_text(build)})

    def evaluate(self):
        build = self.build()
        self.swap_rows, overall = [], None
        self.swaps.delete(*self.swaps.get_children())
        self.results = self.ask("findall([_C, _S, _R], build_check(_B, _C, _S, _R), Rows)", build)["Rows"]
        if not self.results:
            self.set_banner(HINT)
            self.swap_note.config(text="")
        else:
            v = self.ask("build_verdict(_B, V), baseline(_B, W)", build)
            overall = v["V"]
            passed = sum(s == "ok" for _, s, _ in self.results)
            issues = sum(s in ("fail", "warning") for _, s, _ in self.results)
            self.set_banner(f"Overall: {ICONS[overall]}     Socket-only baseline: {SHORT_ICONS[v['W']]}\n"
                            f"Passed rules: {passed} / {len(self.results)}     Issues / warnings: {issues}",
                            overall)
            if overall == "fail":
                self.swap_rows = self.ask(
                    "findall([_T, _O0, _N0, _O, _N, _V], ( replacement(_B, _T, _O0, _N0, _V),"
                    " part_label(_T, _O0, _O), part_label(_T, _N0, _N) ), Rows)", build)["Rows"]
                self.swap_note.config(text="Double-click a swap to apply it." if self.swap_rows
                                      else "No single-part swap resolves every conflict.")
            else:
                self.swap_note.config(text="No replacements needed: there are no failing checks.")
        for i, (kind, _, _, old, new, verdict) in enumerate(self.swap_rows):
            self.swaps.insert("", "end", iid=str(i), tags=(verdict,),
                              values=(TITLE[kind], old, new, SHORT_ICONS[verdict]))
        self.show_checks()

    def show_checks(self):
        self.checks.delete(*self.checks.get_children())
        self.detail.config(text="")
        want = self.filter.get()
        for name, status, reason in self.results:
            if want == "All" or (status == "ok") == (want == "Passed Only"):
                self.checks.insert("", "end", values=(name, SHORT_ICONS[status], reason), tags=(status,))

    def apply_swap(self, event):
        row = self.swaps.identify_row(event.y)
        if not row:
            return
        kind, old, new = self.swap_rows[int(row)][:3]
        for slot in self.slots:
            if slot[0] == kind and self.part(slot) == old:
                slot[2].current(self.parts[kind].index(new) + 1)
                break
        self.evaluate()

if __name__ == "__main__":
    App().mainloop()