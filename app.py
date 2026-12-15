import os
import tkinter as tk
from tkinter import ttk, messagebox
import graph, rules

EMPTY = ""

class FilterBox(ttk.Combobox):
    def __init__(self, master, on_select, **kwargs):
        super().__init__(master, **kwargs)
        self._items = []
        self._on_select = on_select
        self.bind("<KeyRelease>", self._filter)
        self.bind("<<ComboboxSelected>>", lambda _: self._on_select())
        self.bind("<FocusIn>", lambda _: self.delete(0, tk.END) if self.get() == EMPTY else None)

    def set_items(self, values):
        self._items = [EMPTY] + values
        self["values"] = self._items

    def _filter(self, e):
        if e.keysym in ("Up", "Down", "Left", "Right", "Escape", "Tab"):
            return
        q = self.get().strip().lower()
        matches = [v for v in self._items[1:] if q in v.lower()] if q else self._items[1:]
        if e.keysym == "Return" and matches:
            self.set(matches[0])
            self._on_select()
            return
        self["values"] = [EMPTY] + matches


class PCCompatibilityApp(tk.Tk):
    def __init__(self):
        super().__init__()
        self.title("PC Compatibility Checker")
        self.geometry("940x600")

        style = ttk.Style(self)
        style.theme_use("clam")
        style.configure("Treeview", rowheight=25, font=("Segoe UI", 9))
        style.configure("Treeview.Heading", font=("Segoe UI", 9, "bold"))

        try:
            self.kg = rules.KG(graph.build() if os.getenv("OFFLINE") else graph.pull())
        except Exception as e:
            messagebox.showerror("Database Error", f"Cannot read Neo4j ({e!r}).")
            self.destroy()
            return

        self.vars = {}
        self.combos = []
        self._build_ui()
        self._populate()

    def _build_ui(self):
        left = ttk.Frame(self, width=310, padding=12)
        left.pack(side="left", fill="y")
        left.pack_propagate(False)

        ttk.Button(left, text="Clear Build", command=self.reset).pack(fill="x", pady=(0, 8))

        for kind in rules.SINGLE:
            self._add_row(left, kind, kind, f"single_{kind}")
        ttk.Separator(left).pack(fill="x", pady=6)
        for i in (1, 2):
            self._add_row(left, "RAM", f"RAM {i}", f"ram_{i}")
        for i in (1, 2):
            self._add_row(left, "SSD", f"SSD {i}", f"ssd_{i}")

        right = ttk.Frame(self, padding=14)
        right.pack(side="left", fill="both", expand=True)

        self.banner = tk.Label(
            right, text="Select at least two related parts to validate.",
            bg="#e2e8f0", fg="#334155", font=("Segoe UI", 10, "bold"), anchor="w", padx=12, pady=9,
        )
        self.banner.pack(fill="x", pady=(0, 10))

        self.checks_tree = self._make_tree(right, ("Rule", "Status", "Details"), (200, 85, 360), height=11)
        ttk.Label(right, text="Suggested Replacements (double-click to apply)", font=("Segoe UI", 9, "bold")).pack(anchor="w", pady=(10, 4))
        self.swaps_tree = self._make_tree(right, ("Type", "Current", "Replacement", "Result"), (85, 200, 200, 80), height=5)
        self.swaps_tree.bind("<Double-1>", self._apply_swap)

    def _add_row(self, parent, kind, label, key):
        row = ttk.Frame(parent)
        row.pack(fill="x", pady=2)
        ttk.Label(row, text=label, width=11).pack(side="left")
        var = tk.StringVar(value=EMPTY)
        cb = FilterBox(row, on_select=self.evaluate, textvariable=var)
        cb.pack(side="left", fill="x", expand=True)
        self.vars[key] = (kind, var)
        self.combos.append((kind, cb))

    def _make_tree(self, parent, cols, widths, height):
        wrap = ttk.Frame(parent)
        wrap.pack(fill="both", expand=True)
        tree = ttk.Treeview(wrap, columns=cols, show="headings", height=height)
        for c, w in zip(cols, widths):
            tree.heading(c, text=c)
            tree.column(c, width=w, anchor="w")
        for tag, bg, fg in (("ok", "#dcfce7", "#166534"), ("warning", "#fef3c7", "#92400e"),
                            ("fail", "#fee2e2", "#991b1b"), ("unknown", "#f1f5f9", "#475569")):
            tree.tag_configure(tag, background=bg, foreground=fg)
        sb = ttk.Scrollbar(wrap, orient="vertical", command=tree.yview)
        tree.configure(yscrollcommand=sb.set)
        tree.pack(side="left", fill="both", expand=True)
        sb.pack(side="right", fill="y")
        return tree

    def _populate(self):
        self.label_to_id = {
            kind: {self.kg.label(uid): uid for uid in self.kg.parts(kind)}
            for kind in set(rules.SINGLE + rules.MULTI)
        }
        for kind, cb in self.combos:
            cb.set_items(list(self.label_to_id[kind].keys()))

    def reset(self):
        for _, var in self.vars.values():
            var.set(EMPTY)
        self.evaluate()

    def _apply_swap(self, _):
        sel = self.swaps_tree.selection()
        if not sel:
            return
        kind, old_lbl, new_lbl, _ = self.swaps_tree.item(sel[0], "values")
        if kind in rules.SINGLE:
            self.vars[f"single_{kind}"][1].set(new_lbl)
        else:
            prefix = "ram_" if kind == "RAM" else "ssd_"
            for i in (1, 2):
                if self.vars[f"{prefix}{i}"][1].get() == old_lbl:
                    self.vars[f"{prefix}{i}"][1].set(new_lbl)
                    break
        self.evaluate()

    def evaluate(self):
        get = lambda k: self.label_to_id[self.vars[k][0]].get(self.vars[k][1].get())
        build = {k: get(f"single_{k}") for k in rules.SINGLE}
        build["RAM"] = [u for u in (get("ram_1"), get("ram_2")) if u]
        build["SSD"] = [u for u in (get("ssd_1"), get("ssd_2")) if u]

        for t in (self.checks_tree, self.swaps_tree):
            t.delete(*t.get_children())

        results = rules.check(self.kg, build)
        if not results:
            self.banner.config(text="Select at least two related parts to validate.", bg="#e2e8f0", fg="#334155")
            return

        overall = rules.verdict(results)
        ok_count = sum(1 for _, s, _ in results if s == "ok")
        banners = {
            "ok": (f"Compatible ({ok_count}/{len(results)} passed)", "#dcfce7", "#166534"),
            "warning": (f"Compatible with Warnings ({ok_count}/{len(results)} passed)", "#fef3c7", "#92400e"),
            "unknown": (f"Incomplete Data ({ok_count}/{len(results)} confirmed)", "#e2e8f0", "#334155"),
            "fail": (f"Incompatible Build ({ok_count}/{len(results)} passed)", "#fee2e2", "#991b1b"),
        }
        self.banner.config(text=banners[overall][0], bg=banners[overall][1], fg=banners[overall][2])

        short = {"ok": "OK", "warning": "Warning", "unknown": "Unknown", "fail": "Fail"}
        for name, status, reason in results:
            self.checks_tree.insert("", "end", values=(name, short[status], reason), tags=(status,))

        if overall == "fail":
            for kind, cur, rep, new_v in rules.replacements(self.kg, build):
                self.swaps_tree.insert("", "end", values=(kind, cur, rep, short[new_v]), tags=(new_v,))


if __name__ == "__main__":
    PCCompatibilityApp().mainloop()